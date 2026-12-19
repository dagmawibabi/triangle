import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:omni_ai/omni_ai.dart' show ModelInfo, ModelsDev;
import 'package:shared_preferences/shared_preferences.dart';

import '../ai/data/ai.dart';
import 'mcp_server.dart';

// The models a coding agent can work with, from models.dev: the same prices,
// context sizes and capabilities the app's own model picker shows.

/// The models.dev providers whose models [clientName] runs: Anthropic's for
/// Claude Code, OpenAI's for Codex, Google's for Gemini CLI, and the big
/// labs for editors that offer several.
List<String> agentModelLabs(String clientName) => switch (agentDisplayName(clientName)) {
  'Claude Code' || 'Claude' => const ['anthropic'],
  'Codex' => const ['openai'],
  'Gemini CLI' => const ['google'],
  _ => const ['anthropic', 'openai', 'google', 'xai'],
};

/// The labs the menu loads at all.
const _labs = ['anthropic', 'openai', 'google', 'xai'];

/// models.dev's entries for [_labs], cached on the phone for three days.
@immutable
class AgentModelCatalog {
  const AgentModelCatalog({this.dev, this.loading = false, this.error});
  final ModelsDev? dev;
  final bool loading;
  final String? error;

  /// The chat models of [lab] that can call tools, one per name (the short
  /// id over a dated one), newest first.
  List<ModelInfo> modelsOf(String lab) {
    final d = dev;
    if (d == null) return const [];
    final byName = <String, ModelInfo>{};
    for (final m in d.modelsOf(lab, asProvider: lab)) {
      if (!m.toolCall || !m.outputModalities.contains('text') || m.isVariant) continue;
      final had = byName[m.name];
      if (had == null || m.modelId.length < had.modelId.length) byName[m.name] = m.copyWith(lab: lab);
    }
    return byName.values.toList()..sort((a, b) => (b.releaseDate ?? '').compareTo(a.releaseDate ?? ''));
  }

  /// What models.dev knows about [modelId] (an agent's own id or alias).
  Map<String, dynamic>? lookup(String modelId) => dev?.lookup(null, modelId);
}

final agentModelCatalogProvider = NotifierProvider<AgentModelCatalogNotifier, AgentModelCatalog>(
  AgentModelCatalogNotifier.new,
);

class AgentModelCatalogNotifier extends Notifier<AgentModelCatalog> {
  static const _key = 'agent_models.models_dev.v1';
  static const _maxAge = Duration(days: 3);
  bool _started = false;

  @override
  AgentModelCatalog build() => const AgentModelCatalog();

  /// Loads the cache, or models.dev when there is none or it's old.
  Future<void> ensureLoaded() async {
    if (_started) return;
    _started = true;
    DateTime? at;
    try {
      final raw = (await SharedPreferences.getInstance()).getString(_key);
      if (raw != null) {
        final j = jsonDecode(raw) as Map<String, dynamic>;
        at = DateTime.tryParse('${j['at']}');
        state = AgentModelCatalog(dev: ModelsDev.parse(jsonEncode(j['data'])));
      }
    } catch (e) {
      debugPrint('agent models cache unreadable: $e');
    }
    if (state.dev == null || at == null || DateTime.now().difference(at) > _maxAge) await refresh();
  }

  Future<void> refresh() async {
    if (state.loading) return;
    state = AgentModelCatalog(dev: state.dev, loading: true);
    try {
      // The app's own catalog may have fetched models.dev already.
      final full = ref.read(aiProvider).catalog.modelsDev ?? await ModelsDev.fetch();
      final data = <String, dynamic>{
        for (final lab in _labs)
          lab: {
            'models': {for (final m in full.modelsOf(lab, asProvider: lab)) m.modelId: ?full.lookup(lab, m.modelId)},
          },
      };
      state = AgentModelCatalog(dev: ModelsDev.parse(jsonEncode(data)));
      unawaited(
        SharedPreferences.getInstance().then(
          (p) => p.setString(_key, jsonEncode({'at': DateTime.now().toIso8601String(), 'data': data})),
        ),
      );
    } catch (e) {
      state = AgentModelCatalog(dev: state.dev, error: '$e');
    }
  }
}

/// [client]'s models as the menu lists them: the ones it reported (or Claude
/// Code's aliases) with models.dev details where it has them, then models.dev's
/// list for its labs. The menu passes [ModelInfo.modelId] to the agent.
List<ModelInfo> agentModelList(McpClient client, AgentModelCatalog cat) {
  final labs = agentModelLabs(client.name);
  final fromDev = [for (final lab in labs) ...cat.modelsOf(lab)];
  // Claude Code's aliases are only needed while models.dev hasn't loaded.
  final own = client.reportedModels.isNotEmpty ? client.reportedModels : (fromDev.isEmpty ? client.models : const <AgentModel>[]);
  final out = <ModelInfo>[
    for (final m in own)
      ModelsDev.enrich(
        ModelInfo(provider: 'agent', modelId: m.id, name: m.label, toolCall: true, lab: labs.length == 1 ? labs.single : null),
        cat.lookup(m.id),
      ).copyWith(name: m.label),
  ];
  final seen = {for (final m in out) m.modelId};
  for (final m in fromDev) {
    if (seen.add(m.modelId)) out.add(m);
  }
  return out;
}
