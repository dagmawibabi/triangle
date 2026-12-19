import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:omni_ai/omni_ai.dart';

import '../../settings/data/settings.dart';
import 'decision_settings.dart';
import '../../integrations/mcp_oauth.dart';
import '../../calls/vapi.dart';

export 'package:omni_ai/omni_ai.dart' show ModelInfo, ModelType, Voice;

/// Every AI call in the app goes through this one [OmniAI]: chat and tools,
/// images, voices, dictation and the model lists. Keys live in [AppSettings]
/// (the app's own secure storage) and are handed to it as they change.
final aiProvider = Provider<OmniAI>((ref) {
  final ai = OmniAI(
    keyStore: SecureKeyStore(prefix: 'triangle.ai.'),
    loadSavedKeys: false,
    appName: 'Triangle',
    appUrl: 'https://github.com/dagmawibabi/triangle',
  );
  // Installed MCP servers and skills, read now: a new client (after a
  // restore, say) would otherwise list none until something asked.
  // Then OAuth servers whose token is about to run out get a fresh one.
  unawaited(ai.mcp.load().then((_) => McpOAuth.refreshAll(ai.mcp)));
  unawaited(ai.skills.load());
  // The Vapi phone-call key and settings, from secure storage.
  unawaited(VapiStore.load().then((_) => VapiStore.apply(ai)));
  void sync(AppSettings s) {
    // Unchanged keys are ignored, so this is cheap on every settings change.
    ai.setApiKey('gateway', s.vercelKey, persist: false);
    ai.setApiKey('openrouter', s.openRouterKey, persist: false);
    ai.setApiKey('opencode', s.openCodeKey, persist: false);
    ai.setApiKey('google', s.geminiKey, persist: false);
    ai.setApiKey('lmstudio', s.lmStudioUrl, persist: false);
    ai.setApiKey('elevenlabs', s.elevenKey, persist: false);
    ai.setApiKey('addis', s.addisKey, persist: false);
    // The providers added in omni_ai 0.10–0.12. Ollama's "key" is its
    // address; it stays off (no address) until one is given, or omni_ai
    // would count a localhost server that isn't there as set up.
    for (final m in moreProviders) {
      if (m.keyIsAddress) {
        ai.setApiKey(m.id, s.providerEndpoints[m.id] ?? '', persist: false);
        continue;
      }
      ai.setApiKey(m.id, s.providerKeys[m.id] ?? '', persist: false);
      final endpoint = s.providerEndpoints[m.id];
      if (m.endpointLabel != null && endpoint != null) unawaited(ai.setEndpoint(m.id, endpoint, persist: false));
    }
  }

  // Models and voice engines follow the keys: when they load and whenever
  // one is added or removed, not when the person picks something (a model
  // whose key they are about to add stays). After the provider is built,
  // since that writes settings.
  void fit(AppSettings? before, AppSettings s) {
    if (!s.loaded || (before != null && before.loaded && !keysChanged(before, s))) return;
    final f = fitToKeys(ai, s, before: before);
    if (f.chat == s.model &&
        f.image == s.imageModel &&
        f.speech == s.speechModel &&
        f.transcription == s.transcriptionModel &&
        f.voiceEngine == s.voiceEngine &&
        f.dictationEngine == s.dictationEngine) {
      return;
    }
    Future.microtask(
      () => ref
          .read(settingsProvider.notifier)
          .useModels(
            chat: f.chat,
            image: f.image,
            speech: f.speech,
            transcription: f.transcription,
            voiceEngine: f.voiceEngine,
            dictationEngine: f.dictationEngine,
          ),
    );
  }

  sync(ref.read(settingsProvider));
  void syncDecisions(DecisionSettings s) {
    ai.setApiKey('jev', s.apiKey, persist: false);
    ai.jev.model = s.model;
    ai.jev.threshold = s.threshold;
    ai.jev.minConfidence = s.gateConfidence ? s.minConfidence : null;
    ai.jev.longContext = s.longContext;
    ai.jev.client.baseUrl = s.baseUrl;
    ai.jev.client.maxRetries = s.maxRetries;
    ai.jev.client.timeout = Duration(seconds: s.timeoutSeconds);
  }
  syncDecisions(ref.read(decisionSettingsProvider));
  ref.listen(decisionSettingsProvider, (_, next) => syncDecisions(next));
  fit(null, ref.read(settingsProvider));
  // A service without default models (LM Studio) gets one once its list
  // loads.
  var listed = 0;
  void refit() {
    if (ai.catalog.models.length == listed) return;
    listed = ai.catalog.models.length;
    fit(null, ref.read(settingsProvider));
  }

  ai.catalog.addListener(refit);
  ref.onDispose(() => ai.catalog.removeListener(refit));
  ref.listen(settingsProvider, (before, s) {
    sync(s);
    fit(before, s);
  });
  ref.onDispose(ai.dispose);
  ref.onDispose(() { ai.mcp.dispose(); });
  return ai;
});

/// The services chat, image, voice and dictation models are picked from,
/// by their omni_ai provider id.
enum AiRouter {
  vercel('gateway', 'Vercel', 'Vercel AI Gateway'),
  openRouter('openrouter', 'OpenRouter', 'OpenRouter'),
  gemini('google', 'Gemini', 'Google AI Studio'),
  openCode('opencode', 'OpenCode', 'OpenCode Zen'),
  lmStudio('lmstudio', 'LM Studio', 'LM Studio'),
  openAI('openai', 'OpenAI', 'OpenAI'),
  anthropic('anthropic', 'Anthropic', 'Anthropic'),
  groq('groq', 'Groq', 'Groq'),
  xai('xai', 'xAI', 'xAI (Grok)'),
  deepSeek('deepseek', 'DeepSeek', 'DeepSeek'),
  mistral('mistral', 'Mistral', 'Mistral AI'),
  together('together', 'Together', 'Together AI'),
  fireworks('fireworks', 'Fireworks', 'Fireworks AI'),
  cerebras('cerebras', 'Cerebras', 'Cerebras'),
  perplexity('perplexity', 'Perplexity', 'Perplexity'),
  cohere('cohere', 'Cohere', 'Cohere'),
  azure('azure', 'Azure', 'Azure OpenAI'),
  bedrock('bedrock', 'Bedrock', 'Amazon Bedrock'),
  vertex('vertex', 'Vertex', 'Google Vertex AI'),
  ollama('ollama', 'Ollama', 'Ollama');

  const AiRouter(this.providerId, this.short, this.title);
  final String providerId;
  final String short;
  final String title;

  static AiRouter? of(String modelId) {
    final provider = canonicalModelId(modelId).split(':').first;
    return values.where((r) => r.providerId == provider).firstOrNull;
  }

  /// "Vercel AI Gateway", or the provider id for one the app doesn't list.
  static String nameOf(String modelId) => of(modelId)?.title ?? canonicalModelId(modelId).split(':').first;
}

final _providerPrefixes = [
  'gateway:', 'openrouter:', 'opencode:', 'google:', 'lmstudio:', 'elevenlabs:', 'addis:',
  for (final m in moreProviders) '${m.id}:',
];

/// An omni_ai model id (`gateway:openai/gpt-5`) for one saved by earlier
/// versions of the app: `or:` meant OpenRouter, `g:` Google AI Studio, and
/// no prefix the Vercel AI Gateway.
String canonicalModelId(String id) {
  if (id.startsWith('or:')) return 'openrouter:${id.substring(3)}';
  if (id.startsWith('g:')) return 'google:${id.substring(2)}';
  if (id.isEmpty || _providerPrefixes.any(id.startsWith)) return id;
  return 'gateway:$id';
}

/// The models and engines to use with the keys in [s]: each model whose
/// service has no key becomes a default of one that does, an engine whose
/// key is gone falls back to one that works, and a newly added ElevenLabs
/// key ([before] → [s]) switches reading aloud to ElevenLabs.
({String chat, String image, String speech, String transcription, VoiceEngine voiceEngine, DictationEngine dictationEngine})
fitToKeys(OmniAI ai, AppSettings s, {AppSettings? before}) {
  bool aiFor(ModelType type) => keyedModel(ai, type) != null;
  final elevenAdded = before != null && before.loaded && !before.hasElevenKey && s.hasElevenKey;
  var voice = s.voiceEngine;
  if (elevenAdded && voice != VoiceEngine.addis) voice = VoiceEngine.elevenLabs;
  final voiceWorks = switch (voice) {
    VoiceEngine.device => true,
    VoiceEngine.ai => aiFor(ModelType.speech),
    VoiceEngine.addis => s.hasAddisKey,
    VoiceEngine.elevenLabs => s.hasElevenKey,
  };
  if (!voiceWorks) {
    voice = s.hasElevenKey ? VoiceEngine.elevenLabs : (aiFor(ModelType.speech) ? VoiceEngine.ai : VoiceEngine.device);
  }
  var dictation = s.dictationEngine;
  final dictationWorks = switch (dictation) {
    DictationEngine.device => true,
    DictationEngine.ai => aiFor(ModelType.transcription),
    DictationEngine.elevenLabs => s.hasElevenKey,
  };
  if (!dictationWorks) dictation = aiFor(ModelType.transcription) ? DictationEngine.ai : DictationEngine.device;
  return (
    chat: usableModel(ai, s.model, ModelType.text),
    image: usableModel(ai, s.imageModel, ModelType.image),
    speech: usableModel(ai, s.speechModel, ModelType.speech),
    transcription: usableModel(ai, s.transcriptionModel, ModelType.transcription),
    voiceEngine: voice,
    dictationEngine: dictation,
  );
}

/// Whether a key (or the LM Studio address) was added, changed or removed.
bool keysChanged(AppSettings a, AppSettings b) =>
    a.vercelKey != b.vercelKey ||
    a.openRouterKey != b.openRouterKey ||
    a.openCodeKey != b.openCodeKey ||
    a.geminiKey != b.geminiKey ||
    a.lmStudioUrl != b.lmStudioUrl ||
    a.elevenKey != b.elevenKey ||
    a.addisKey != b.addisKey ||
    !mapEquals(a.providerKeys, b.providerKeys) ||
    !mapEquals(a.providerEndpoints, b.providerEndpoints);

/// [id] when its service has a key; otherwise the default [type] model of
/// the first service the person added a key for (Vercel AI Gateway,
/// OpenRouter, Google AI Studio, OpenCode Zen, then LM Studio). Unchanged when no service has one.
String usableModel(OmniAI ai, String id, ModelType type) {
  final c = canonicalModelId(id);
  final router = AiRouter.of(c);
  if (router == null || ai.provider(router.providerId).isConfigured) return c;
  return keyedModel(ai, type) ?? c;
}

/// A [type] model of a service with a key: its default, or (for one with
/// no defaults, like LM Studio) the first model it lists. Null when none.
String? keyedModel(OmniAI ai, ModelType type) {
  bool keyed(AiRouter r) => ai.provider(r.providerId).isConfigured;
  for (final r in AiRouter.values.where(keyed)) {
    final model = ai.provider(r.providerId).defaultModels[type];
    if (model != null) return '${r.providerId}:$model';
  }
  for (final m in ai.catalog.models) {
    final r = AiRouter.of(m.id);
    if (r != null && keyed(r) && !m.isVariant && m.supports(type)) return m.id;
  }
  return null;
}

/// The chat model to try when [primary] fails: the one picked in Settings,
/// or else a free one (price 0, an OpenRouter `:free` model, or a local LM
/// Studio model) from a service with a key that can use tools. Null when
/// there is none, or it would be [primary] again.
String? fallbackChatModel(OmniAI ai, AppSettings s, String primary) {
  final p = canonicalModelId(primary);
  bool keyed(String id) {
    final r = AiRouter.of(id);
    return r != null && ai.provider(r.providerId).isConfigured;
  }

  final chosen = s.fallbackModel.trim();
  if (chosen.isNotEmpty) {
    final c = canonicalModelId(chosen);
    return c != p && keyed(c) ? c : null;
  }
  bool free(ModelInfo m) =>
      m.modelId.endsWith(':free') ||
      AiRouter.of(m.id) == AiRouter.lmStudio ||
      (m.inputPrice == 0 && m.outputPrice == 0);
  final candidates = [
    for (final m in ai.catalog.models)
      if (m.id != p && !m.isVariant && m.isText && m.toolCall && keyed(m.id) && free(m)) m,
  ];
  if (candidates.isEmpty) return null;
  // Bigger context windows first: they take the conversation as it is.
  candidates.sort((a, b) => (b.contextWindow ?? 0).compareTo(a.contextWindow ?? 0));
  return candidates.first.id;
}

/// The model a watch or routine runs on, for its choice [choice]: `free` (a
/// free model a keyed service offers, else the cheapest), `cheap` (the
/// cheapest that can use tools), `main` (the chat's model) or a model id.
/// Falls back to the chat's model when the catalog has nothing to offer
/// (not loaded yet, or no key for a cheaper one).
String automationModel(OmniAI ai, AppSettings s, String choice) {
  final main = canonicalModelId(s.model);
  bool keyed(String id) {
    final r = AiRouter.of(id);
    return r != null && ai.provider(r.providerId).isConfigured;
  }

  switch (choice) {
    case 'main' || '':
      return main;
    case 'free' || 'cheap':
      final usable = [
        for (final m in ai.catalog.models)
          if (!m.isVariant && m.isText && m.toolCall && keyed(m.id)) m,
      ];
      if (usable.isEmpty) return main;
      bool free(ModelInfo m) =>
          m.modelId.endsWith(':free') || AiRouter.of(m.id) == AiRouter.lmStudio || (m.inputPrice == 0 && m.outputPrice == 0);
      double price(ModelInfo m) => (m.inputPrice ?? double.infinity) + 4 * (m.outputPrice ?? double.infinity);
      if (choice == 'free') {
        final frees = usable.where(free).toList()
          // Larger context first: watch runs carry their chat's history.
          ..sort((a, b) => (b.contextWindow ?? 0).compareTo(a.contextWindow ?? 0));
        if (frees.isNotEmpty) return frees.first.id;
      }
      final priced = usable.where((m) => price(m).isFinite).toList()..sort((a, b) => price(a).compareTo(price(b)));
      if (priced.isEmpty) return main;
      // Never pricier than the chat's own model.
      final mainInfo = ai.catalog.byId(main);
      final best = priced.first;
      if (mainInfo != null && price(mainInfo).isFinite && price(best) >= price(mainInfo)) return main;
      return best.id;
    default:
      final c = canonicalModelId(choice);
      return keyed(c) ? c : main;
  }
}

/// Whether a failed run is worth trying again on another model: not a stop,
/// and not something the user's input caused.
bool worthFallback(Object e) {
  if (e is AiCancelledException) return false;
  if (e is ObjectParseException) return false;
  return e is AiException || e is TimeoutException || e.toString().contains('SocketException');
}

/// The model's own id without the provider: `openai/gpt-5`.
String modelLabel(String id) {
  final c = canonicalModelId(id);
  final colon = c.indexOf(':');
  return colon < 0 ? c : c.substring(colon + 1);
}

/// The app's thinking setting as omni_ai's reasoning effort. Auto leaves it
/// to the model.
ReasoningEffort? reasoningFor(Thinking t) => switch (t) {
  Thinking.auto => null,
  Thinking.off => ReasoningEffort.none,
  Thinking.low => ReasoningEffort.low,
  Thinking.medium => ReasoningEffort.medium,
  Thinking.high => ReasoningEffort.high,
};

/// A sentence for the person: where to add a missing key, or what the
/// provider said.
String aiErrorText(Object e) => switch (e) {
  MissingApiKeyException(:final provider) =>
    'Add ${switch (provider) {
      'gateway' => 'a Vercel AI Gateway',
      'openrouter' => 'an OpenRouter',
      'opencode' => 'an OpenCode Zen',
      'google' => 'a Google AI Studio Gemini',
      'elevenlabs' => 'an ElevenLabs',
      'addis' => 'an Addis AI',
      final id => switch (moreProviders.where((m) => m.id == id).firstOrNull) {
        final MoreProvider m => 'a${'aeiou'.contains(m.title[0].toLowerCase()) ? 'n' : ''} ${m.title}',
        null => 'an API',
      },
    }} key in Settings to use this model.',
  AiCancelledException() => 'Stopped.',
  AiException(:final message) => message,
  _ => '$e',
};

/// How the app's screens group and sort catalog models.
extension AppModelInfo on ModelInfo {
  /// The service it is reached through.
  AiRouter? get router => AiRouter.of(id);

  /// Who makes it (`anthropic`), for the maker filter.
  String get maker => lab ?? (modelId.contains('/') ? modelId.split('/').first : provider);

  bool get isText => supports(ModelType.text) && outputModalities.contains('text');

  /// "Chat", "Image", "Voice"…: what kind of model it is.
  String get kindLabel => types.map((t) => t.label).join(', ');
}

extension ModelPickerTitle on ModelType {
  /// "Chat model", "Voice model"…
  String get pickerTitle => '$label model';
}

/// The model lists of every router the app uses, with models.dev details.
@immutable
class CatalogState {
  const CatalogState({this.models = const [], this.loading = false, this.error, this.fetchedAt, this.providerErrors = const {}});

  final List<ModelInfo> models;
  final bool loading;
  final String? error;
  final DateTime? fetchedAt;

  /// What went wrong listing each provider's models, by omni_ai provider id.
  final Map<String, String> providerErrors;

  /// Models of a router for [type], without batch variants. ElevenLabs and
  /// Addis AI have engines of their own in Settings, so they aren't listed.
  List<ModelInfo> ofKind(ModelType type) => models
      .where((m) => !m.isVariant && m.supports(type) && AiRouter.of(m.id) != null)
      .where((m) => type != ModelType.text || m.outputModalities.contains('text'))
      .toList();

  ModelInfo? byId(String id) {
    final c = canonicalModelId(id);
    return models.where((m) => m.id == c).firstOrNull;
  }
}

class ModelCatalogNotifier extends Notifier<CatalogState> {
  /// Lists fetched straight from a provider when the catalog came back
  /// without them (a key added while another load ran, or a load that never
  /// finished), by provider id, and why one couldn't be fetched.
  final Map<String, List<ModelInfo>> _direct = {};
  final Map<String, String> _directErrors = {};
  bool _fixing = false;

  @override
  CatalogState build() {
    final catalog = ref.watch(aiProvider).catalog;
    void sync() => state = _read(catalog);
    catalog.addListener(sync);
    ref.onDispose(() => catalog.removeListener(sync));
    // A key added or changed: its models are fetched, whatever the catalog
    // was doing at the time.
    ref.listen(settingsProvider, (before, s) {
      if (before != null && before.loaded && s.loaded && keysChanged(before, s)) {
        for (final r in AiRouter.values) {
          _direct.remove(r.providerId);
          _directErrors.remove(r.providerId);
        }
        Future.delayed(const Duration(milliseconds: 300), () => _fillMissing(force: true));
      }
    });
    return _read(catalog);
  }

  CatalogState _read(ModelCatalog c) {
    final listed = {for (final m in c.models) m.provider};
    final models = [
      ...c.models,
      for (final e in _direct.entries)
        if (!listed.contains(e.key)) ...e.value,
    ];
    final errors = {...c.errors, ..._directErrors};
    return CatalogState(
      models: models,
      loading: c.loading || _fixing,
      fetchedAt: c.fetchedAt,
      providerErrors: errors,
      error: models.isEmpty && errors.isNotEmpty ? 'Could not reach the model lists. Check your connection.' : null,
    );
  }

  ModelCatalog get _catalog => ref.read(aiProvider).catalog;

  /// The cached lists, refreshed when they are more than three days old.
  Future<void> ensureLoaded() async {
    await _catalog.load().timeout(const Duration(seconds: 75), onTimeout: () {});
    await _fillMissing();
  }

  /// Fetches every list again. A load already running is waited for first,
  /// so the refresh asked for really happens (and sees keys added since).
  Future<void> refresh() async {
    if (_catalog.isLoading) await _catalog.load().timeout(const Duration(seconds: 75), onTimeout: () {});
    await _catalog.refresh().timeout(const Duration(seconds: 75), onTimeout: () {});
    await _fillMissing(force: true);
  }

  /// Any service with a key but no models in the catalog is asked directly.
  Future<void> _fillMissing({bool force = false}) async {
    if (_fixing) return;
    final ai = ref.read(aiProvider);
    final have = {for (final m in _catalog.models) m.provider};
    final missing = [
      for (final r in AiRouter.values)
        if (ai.provider(r.providerId).isConfigured && !have.contains(r.providerId) && (force || !_direct.containsKey(r.providerId))) r,
    ];
    if (missing.isEmpty) return;
    _fixing = true;
    state = _read(_catalog);
    try {
      await Future.wait([
        for (final r in missing)
          ai.provider(r.providerId).listModels().timeout(const Duration(seconds: 40)).then(
            (list) {
              _direct[r.providerId] = list;
              if (list.isEmpty) {
                _directErrors[r.providerId] = 'The service answered with no models for this key.';
              } else {
                _directErrors.remove(r.providerId);
              }
            },
            onError: (Object e) {
              _directErrors[r.providerId] = aiErrorText(e);
            },
          ),
      ]);
    } finally {
      _fixing = false;
      if (ref.mounted) state = _read(_catalog);
    }
  }
}

final modelCatalogProvider = NotifierProvider<ModelCatalogNotifier, CatalogState>(ModelCatalogNotifier.new);


/// A provider omni_ai added in 0.10–0.12, as Settings lists it.
@immutable
class MoreProvider {
  const MoreProvider(
    this.id,
    this.title,
    this.where, {
    required this.help,
    this.does = 'Chat',
    this.endpointLabel,
    this.endpointHint,
    this.keyIsAddress = false,
    this.balance = false,
  });

  /// omni_ai's provider id.
  final String id;
  final String title;

  /// Where the key is made.
  final String where;
  final String help;

  /// What it is used for here: "Chat", "Voice", "Images"…
  final String does;

  /// The extra field some need: Azure's endpoint, Bedrock's region,
  /// Vertex's project, Ollama's address.
  final String? endpointLabel;
  final String? endpointHint;

  /// Ollama needs no key; its address is everything.
  final bool keyIsAddress;

  /// Whether omni_ai can read the account's balance (`ai.credits`).
  final bool balance;
}

/// Every provider Settings → AI → More providers offers, in that order.
const moreProviders = <MoreProvider>[
  MoreProvider('openai', 'OpenAI', 'platform.openai.com → API keys', help: 'https://platform.openai.com/api-keys', does: 'Chat, images, voice'),
  MoreProvider('anthropic', 'Anthropic', 'console.anthropic.com → API keys', help: 'https://console.anthropic.com/settings/keys'),
  MoreProvider('groq', 'Groq', 'console.groq.com → API keys. Very fast open models.', help: 'https://console.groq.com/keys', does: 'Chat, voice'),
  MoreProvider('xai', 'xAI (Grok)', 'console.x.ai → API keys', help: 'https://console.x.ai', does: 'Chat, images'),
  MoreProvider('deepseek', 'DeepSeek', 'platform.deepseek.com → API keys', help: 'https://platform.deepseek.com/api_keys', balance: true),
  MoreProvider('mistral', 'Mistral AI', 'console.mistral.ai → API keys', help: 'https://console.mistral.ai/api-keys', does: 'Chat, voice'),
  MoreProvider('together', 'Together AI', 'api.together.ai → Settings → API keys', help: 'https://api.together.ai/settings/api-keys'),
  MoreProvider('fireworks', 'Fireworks AI', 'fireworks.ai → Account → API keys', help: 'https://fireworks.ai/account/api-keys'),
  MoreProvider('cerebras', 'Cerebras', 'cloud.cerebras.ai → API keys', help: 'https://cloud.cerebras.ai'),
  MoreProvider('perplexity', 'Perplexity', 'perplexity.ai → Settings → API. Answers with web sources.', help: 'https://www.perplexity.ai/settings/api'),
  MoreProvider('cohere', 'Cohere', 'dashboard.cohere.com → API keys', help: 'https://dashboard.cohere.com/api-keys'),
  MoreProvider('azure', 'Azure OpenAI', 'Azure portal → your OpenAI resource → Keys and Endpoint', help: 'https://portal.azure.com',
      endpointLabel: 'Endpoint', endpointHint: 'https://my-resource.openai.azure.com'),
  MoreProvider('bedrock', 'Amazon Bedrock', 'AWS console → Bedrock → API keys', help: 'https://console.aws.amazon.com/bedrock',
      endpointLabel: 'Region', endpointHint: 'us-east-1'),
  MoreProvider('vertex', 'Google Vertex AI', 'Google Cloud console → Vertex AI → API key', help: 'https://console.cloud.google.com/vertex-ai',
      endpointLabel: 'Project', endpointHint: 'my-gcp-project'),
  MoreProvider('ollama', 'Ollama', 'Models running on your computer: run `ollama serve` with OLLAMA_HOST=0.0.0.0 and use its address.',
      help: 'https://ollama.com', endpointLabel: 'Address', endpointHint: '192.168.1.20:11434', keyIsAddress: true),
  MoreProvider('deepgram', 'Deepgram', 'console.deepgram.com → API keys', help: 'https://console.deepgram.com', does: 'Voice, dictation'),
  MoreProvider('assemblyai', 'AssemblyAI', 'assemblyai.com → Dashboard → API keys', help: 'https://www.assemblyai.com/dashboard', does: 'Dictation'),
  MoreProvider('cartesia', 'Cartesia', 'play.cartesia.ai → API keys', help: 'https://play.cartesia.ai/keys', does: 'Voice'),
  MoreProvider('fal', 'fal', 'fal.ai → Dashboard → Keys', help: 'https://fal.ai/dashboard/keys', does: 'Images, video'),
  MoreProvider('replicate', 'Replicate', 'replicate.com → Account → API tokens', help: 'https://replicate.com/account/api-tokens', does: 'Images, video'),
  MoreProvider('voyage', 'Voyage AI', 'dashboard.voyageai.com → API keys', help: 'https://dashboard.voyageai.com', does: 'Search ranking'),
];

/// Providers whose remaining balance omni_ai can read with `ai.credits`.
const balanceProviders = {'gateway', 'openrouter', 'deepseek'};

/// The credit left on [providerId]'s account, read with omni_ai as soon as
/// something shows it: null when it has no key or publishes no balance. Read
/// again when its key changes, and kept five minutes after nothing shows it.
final providerCreditsProvider = FutureProvider.autoDispose.family<ProviderCredits?, String>((ref, id) async {
  final key = ref.watch(
    settingsProvider.select(
      (s) => switch (id) {
        'gateway' => s.vercelKey,
        'openrouter' => s.openRouterKey,
        _ => s.providerKeys[id] ?? '',
      },
    ),
  );
  if (key.trim().isEmpty || !balanceProviders.contains(id)) return null;
  final link = ref.keepAlive();
  final timer = Timer(const Duration(minutes: 5), link.close);
  ref.onDispose(timer.cancel);
  final ai = ref.read(aiProvider);
  // The key that was just saved, in case the settings listener hasn't
  // handed it over yet (an unchanged key is ignored).
  ai.setApiKey(id, key, persist: false);
  return ai.credits(id).timeout(const Duration(seconds: 20));
});
