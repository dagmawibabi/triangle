import 'dart:convert';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:omni_ai/omni_ai.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ai/data/ai.dart';

/// Long-term memory, on this phone only: omni_ai's [AgentMemory]
/// (`ai.memory`), whose tools the assistant uses and whose memories are in
/// every conversation's prompt. This mirrors it for the Memory screen.
class MemoryStore extends Notifier<List<MemoryItem>> {
  /// Where the app kept memories before omni_ai did.
  static const _legacyKey = 'memories.v1';

  AgentMemory get _memory => ref.read(aiProvider).memory;

  @override
  List<MemoryItem> build() {
    final memory = ref.watch(aiProvider).memory;
    void sync() => unawaited(_reload());
    memory.addListener(sync);
    ref.onDispose(() => memory.removeListener(sync));
    unawaited(_migrate().then((_) => _reload()));
    return const [];
  }

  Future<void> _reload() async {
    final all = await _memory.all();
    if (ref.mounted) state = all;
  }

  /// Moves memories saved by earlier versions into omni_ai's store, once.
  Future<void> _migrate() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_legacyKey);
      if (raw == null) return;
      for (final m in jsonDecode(raw) as List) {
        final item = MemoryItem.fromJson(m as Map);
        if (item.text.trim().isNotEmpty) await _memory.store.save(_memory.scope, item.text, tags: item.tags);
      }
      await prefs.remove(_legacyKey);
    } catch (e) {
      debugPrint('[Memory] migrating: $e');
    }
  }

  Future<MemoryItem> add(String content, {List<String> tags = const []}) => _memory.save(content, tags: tags);

  Future<MemoryItem?> update(String id, {String? content, List<String>? tags}) =>
      _memory.update(id, text: content, tags: tags);

  Future<bool> remove(String id) => _memory.remove(id);

  /// Forgets every memory.
  Future<void> clear() => _memory.clear();

  /// How many memories go in each conversation's prompt (the newest).
  int get inPrompt => _memory.maxRecall;
}

final memoryProvider = NotifierProvider<MemoryStore, List<MemoryItem>>(MemoryStore.new);

// ---- what gets saved -------------------------------------------------------
//
// The assistant saves with `remember`. Before a memory is kept it goes
// through [checkMemory]: the user's saving setting (Settings → Memory), and
// checks that keep memory to lasting facts, not everything said in passing.

/// Words that mean the user asked for something to be remembered.
final _askedToRemember = RegExp(
  r"\b(remember|don'?t forget|do not forget|keep in mind|note (that|this|down)|make a note|save (this|that)|"
  r"from now on|going forward|always|never|in (the )?future|my (name|birthday|address|preference)|call me)\b",
  caseSensitive: false,
);

/// Details that are true only for a while: not worth a memory.
final _passing = RegExp(
  r"\b(today|tonight|this (morning|afternoon|evening|week)|right now|at the moment|currently|just now|"
  r"in (a|an|\d+) (minute|hour)s?|tomorrow|yesterday)\b",
  caseSensitive: false,
);

/// Secrets the assistant must not keep in memory (they belong in the vault).
final _secret = RegExp(
  r"(password|passcode|\bpin\b|otp|one.time code|api.?key|secret|token|seed phrase|cvv|"
  r"\b(?:\d[ -]?){13,19}\b|\b(sk|pk|rk)-[A-Za-z0-9_-]{12,}|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{20,})",
  caseSensitive: false,
);

/// The outcome of checking a memory before it is saved.
sealed class MemoryCheck {
  const MemoryCheck();
}

/// Save it.
class MemorySave extends MemoryCheck {
  const MemorySave();
}

/// Don't: [reason] goes back to the assistant.
class MemoryRefuse extends MemoryCheck {
  const MemoryRefuse(this.reason);
  final String reason;
}

/// Already known: [existing] says the same, so it is updated instead.
class MemoryDuplicate extends MemoryCheck {
  const MemoryDuplicate(this.existing);
  final MemoryItem existing;
}

Set<String> _words(String t) => {
  for (final w in t.toLowerCase().split(RegExp(r'[^a-z0-9\u1200-\u137f]+')))
    if (w.length > 2) w,
};

/// How alike two memories are, 0 to 1 (shared words over all words).
double memorySimilarity(String a, String b) {
  final x = _words(a), y = _words(b);
  if (x.isEmpty || y.isEmpty) return 0;
  return x.intersection(y).length / x.union(y).length;
}

/// Whether [text] may be saved. [mode] is Settings → Memory → Saving;
/// [asked] the user's latest message(s) in the conversation; [untrusted]
/// that this run read text other people wrote; [unattended] that no one is
/// in the conversation (a watch, a routine).
MemoryCheck checkMemory(
  String text, {
  required String mode,
  required String asked,
  required List<MemoryItem> existing,
  bool untrusted = false,
  bool unattended = false,
}) {
  final t = text.trim();
  if (mode == 'off') {
    return const MemoryRefuse('Saving memories is off (Settings → Memory). Tell the user they can add it there themselves.');
  }
  if (t.length < 6) return const MemoryRefuse('Too short to be a useful memory.');
  if (t.length > 500) return const MemoryRefuse('Too long: keep a memory to one short, self-contained sentence or two.');
  if (_secret.hasMatch(t)) {
    return const MemoryRefuse('It looks like a password, key, code or card number: those don\'t go in memory. The vault (save_to_vault) is for them.');
  }
  final explicit = _askedToRemember.hasMatch(asked);
  // Text from other people must not plant memories.
  if (unattended && !explicit) {
    return const MemoryRefuse('Memories are only saved while the user is in the conversation, not from automations.');
  }
  if (untrusted && !explicit) {
    return const MemoryRefuse('This run read messages other people wrote, so memories are saved only when the user asks.');
  }
  if (mode == 'explicit' && !explicit) {
    return const MemoryRefuse('The user saves memories only when they ask ("remember…"). Don\'t save this; you may ask if they want it kept.');
  }
  if (!explicit && _passing.hasMatch(t)) {
    return const MemoryRefuse('That is only true for now. Save lasting preferences and facts, not passing details.');
  }
  MemoryItem? closest;
  var best = 0.0;
  for (final m in existing) {
    final s = memorySimilarity(t, m.text);
    if (s > best) (best, closest) = (s, m);
  }
  if (closest != null && best >= 0.75) return MemoryDuplicate(closest);
  return const MemorySave();
}

/// A memory the assistant wanted to keep, waiting for the user (Settings →
/// Memory → Review new memories).
class MemorySuggestion {
  const MemorySuggestion({required this.id, required this.text, this.tags = const [], required this.at, this.conversationId});

  factory MemorySuggestion.fromJson(Map j) => MemorySuggestion(
    id: '${j['id']}',
    text: '${j['text']}',
    tags: [for (final t in (j['tags'] as List? ?? const [])) '$t'],
    at: DateTime.tryParse('${j['at']}') ?? DateTime.now(),
    conversationId: j['conversation'] as String?,
  );

  final String id;
  final String text;
  final List<String> tags;
  final DateTime at;
  final String? conversationId;

  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
    if (tags.isNotEmpty) 'tags': tags,
    'at': at.toIso8601String(),
    'conversation': ?conversationId,
  };
}

class MemorySuggestions extends Notifier<List<MemorySuggestion>> {
  static const _key = 'memory_suggestions.v1';

  @override
  List<MemorySuggestion> build() {
    unawaited(_load());
    return const [];
  }

  Future<void> _load() async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString(_key);
      if (raw == null || !ref.mounted) return;
      state = [for (final j in jsonDecode(raw) as List) MemorySuggestion.fromJson(j as Map)];
    } catch (e) {
      debugPrint('[Memory] suggestions: $e');
    }
  }

  Future<void> _save() async =>
      (await SharedPreferences.getInstance()).setString(_key, jsonEncode([for (final s in state) s.toJson()]));

  Future<MemorySuggestion> add(String text, {List<String> tags = const [], String? conversationId}) async {
    final s = MemorySuggestion(
      id: DateTime.now().microsecondsSinceEpoch.toRadixString(36),
      text: text.trim(),
      tags: tags,
      at: DateTime.now(),
      conversationId: conversationId,
    );
    state = [...state.where((o) => memorySimilarity(o.text, s.text) < 0.75), s];
    await _save();
    return s;
  }

  /// Keeps it: it becomes a memory, optionally with [text] edited.
  Future<void> keep(String id, {String? text}) async {
    final s = state.where((o) => o.id == id).firstOrNull;
    if (s == null) return;
    await ref.read(memoryProvider.notifier).add(text ?? s.text, tags: s.tags);
    await dismiss(id);
  }

  Future<void> dismiss(String id) async {
    state = [for (final o in state) if (o.id != id) o];
    await _save();
  }

  Future<void> keepAll() async {
    for (final s in [...state]) {
      await keep(s.id);
    }
  }
}

final memorySuggestionsProvider = NotifierProvider<MemorySuggestions, List<MemorySuggestion>>(MemorySuggestions.new);
