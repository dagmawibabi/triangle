import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:omni_ai/omni_ai.dart' show MemoryItem;

import '../../../app/theme.dart';
import '../../../core/widgets/app_sheet.dart';
import '../../settings/data/settings.dart';
import '../memory.dart';

/// Everything the assistant remembers: search, tags, what it suggested
/// keeping, and how choosy it is about saving.
class MemoryScreen extends ConsumerStatefulWidget {
  const MemoryScreen({super.key});

  @override
  ConsumerState<MemoryScreen> createState() => _MemoryScreenState();
}

class _MemoryScreenState extends ConsumerState<MemoryScreen> {
  final _search = TextEditingController();
  bool _searching = false;
  String? _tag;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _forget(MemoryItem m) async {
    await ref.read(memoryProvider.notifier).remove(m.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Forgotten'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => ref.read(memoryProvider.notifier).add(m.text, tags: m.tags),
          ),
        ),
      );
  }

  Future<void> _forgetAll(int count) async {
    if (!await confirmDelete(
      context,
      title: 'Forget everything?',
      message: 'All $count memories are deleted. The assistant starts every conversation knowing nothing about you.',
      action: 'Forget all',
    )) {
      return;
    }
    await ref.read(memoryProvider.notifier).clear();
    if (mounted) showSnack(context, 'Memory cleared');
  }

  static String _monthOf(DateTime d) {
    final now = DateTime.now();
    final days = now.difference(d).inDays;
    if (days < 7) return 'This week';
    if (d.year == now.year && d.month == now.month) return 'Earlier this month';
    return DateFormat(d.year == now.year ? 'MMMM' : 'MMMM y').format(d);
  }

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(memoryProvider);
    final suggested = ref.watch(memorySuggestionsProvider);
    final settings = ref.watch(settingsProvider);
    final limit = ref.read(memoryProvider.notifier).inPrompt;
    final q = _search.text.trim().toLowerCase();
    final tags = <String, int>{};
    for (final m in all) {
      for (final t in m.tags) {
        tags[t] = (tags[t] ?? 0) + 1;
      }
    }
    // Newest first; the prompt gets the newest [limit].
    final newest = all.reversed.toList();
    final outOfPrompt = {for (final m in newest.skip(limit)) m.id};
    final shown = [
      for (final m in newest)
        if ((_tag == null || m.tags.contains(_tag)) &&
            (q.isEmpty || m.text.toLowerCase().contains(q) || m.tags.any((t) => t.toLowerCase().contains(q))))
          m,
    ];
    final groups = <String, List<MemoryItem>>{};
    for (final m in shown) {
      groups.putIfAbsent(_monthOf(m.updatedAt), () => []).add(m);
    }

    return Scaffold(
      appBar: AppBar(
        title: _searching
            ? TextField(
                controller: _search,
                autofocus: true,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(hintText: 'Search memories', border: InputBorder.none),
              )
            : const Text('Memory'),
        actions: [
          IconButton(
            tooltip: _searching ? 'Close search' : 'Search',
            icon: Icon(_searching ? Icons.close_rounded : Icons.search_rounded),
            onPressed: () => setState(() {
              _searching = !_searching;
              if (!_searching) _search.clear();
            }),
          ),
          PopupMenuButton<String>(
            onSelected: (v) => switch (v) {
              'settings' => showMemorySettings(context),
              'forget' => _forgetAll(all.length),
              _ => null,
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'settings', child: Text('What gets saved')),
              if (all.isNotEmpty) const PopupMenuItem(value: 'forget', child: Text('Forget everything')),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.text,
        foregroundColor: AppColors.bg,
        onPressed: () => showMemoryEditor(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Remember'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(Space.l, Space.s, Space.l, 96),
        children: [
          _Overview(count: all.length, limit: limit, mode: settings.memorySaving, review: settings.memoryReview),
          if (suggested.isNotEmpty) ...[
            const SizedBox(height: Space.l),
            Row(
              children: [
                Expanded(child: Text('SUGGESTED · ${suggested.length}', style: context.text.labelSmall)),
                if (suggested.length > 1)
                  TextButton(
                    onPressed: () => ref.read(memorySuggestionsProvider.notifier).keepAll(),
                    child: const Text('Keep all'),
                  ),
              ],
            ),
            for (final s in suggested.reversed) _SuggestionCard(suggestion: s),
          ],
          if (tags.isNotEmpty && all.isNotEmpty) ...[
            const SizedBox(height: Space.m),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text('All · ${all.length}'),
                      selected: _tag == null,
                      onSelected: (_) => setState(() => _tag = null),
                    ),
                  ),
                  for (final e in (tags.entries.toList()..sort((a, b) => b.value.compareTo(a.value))))
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text('#${e.key} · ${e.value}'),
                        selected: _tag == e.key,
                        onSelected: (on) => setState(() => _tag = on ? e.key : null),
                      ),
                    ),
                ],
              ),
            ),
          ],
          if (all.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Space.x4),
              child: Column(
                children: [
                  Icon(Icons.bookmarks_outlined, size: 40, color: AppColors.text3),
                  const SizedBox(height: Space.m),
                  Text(
                    'Nothing remembered yet.\nTell the assistant "remember that…" or add something here. '
                    'Memories stay on this phone and are part of every conversation.',
                    textAlign: TextAlign.center,
                    style: context.text.bodySmall,
                  ),
                ],
              ),
            )
          else if (shown.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Space.x4),
              child: Text('No memory matches.', textAlign: TextAlign.center, style: context.text.bodySmall),
            ),
          for (final g in groups.entries) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.xs, Space.l, 0, Space.s),
              child: Text(g.key.toUpperCase(), style: context.text.labelSmall),
            ),
            for (final m in g.value)
              Padding(
                padding: const EdgeInsets.only(bottom: Space.s),
                child: Dismissible(
                  key: ValueKey(m.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: Space.l),
                    decoration: BoxDecoration(color: AppColors.danger, borderRadius: BorderRadius.circular(Radii.l)),
                    child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
                  ),
                  onDismissed: (_) => _forget(m),
                  child: _MemoryCard(memory: m, query: q, outOfPrompt: outOfPrompt.contains(m.id), onTag: (t) => setState(() => _tag = t)),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _Overview extends StatelessWidget {
  const _Overview({required this.count, required this.limit, required this.mode, required this.review});
  final int count;
  final int limit;
  final String mode;
  final bool review;

  @override
  Widget build(BuildContext context) {
    final saving = switch (mode) {
      'off' => 'The assistant doesn\'t save memories',
      'explicit' => 'Saves only when you say "remember"',
      _ => 'Saves lasting preferences and facts, not passing details',
    };
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(Radii.l),
      child: InkWell(
        borderRadius: BorderRadius.circular(Radii.l),
        onTap: () => showMemorySettings(context),
        child: Padding(
          padding: const EdgeInsets.all(Space.l),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(Space.s),
                decoration: BoxDecoration(color: AppColors.accentDim, borderRadius: BorderRadius.circular(Radii.m)),
                child: Icon(Icons.psychology_alt_outlined, color: AppColors.accent),
              ),
              const SizedBox(width: Space.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      count == 0 ? 'No memories' : '$count memor${count == 1 ? 'y' : 'ies'}${count > limit ? ' · newest $limit in each chat' : ''}',
                      style: context.text.titleSmall,
                    ),
                    const SizedBox(height: 2),
                    Text('$saving${review && mode != 'off' ? ' · you review each one' : ''}', style: context.text.bodySmall),
                  ],
                ),
              ),
              Icon(Icons.tune_rounded, size: 20, color: AppColors.text3),
            ],
          ),
        ),
      ),
    );
  }
}

class _MemoryCard extends StatelessWidget {
  const _MemoryCard({required this.memory, required this.query, required this.outOfPrompt, required this.onTag});
  final MemoryItem memory;
  final String query;
  final bool outOfPrompt;
  final ValueChanged<String> onTag;

  @override
  Widget build(BuildContext context) {
    final m = memory;
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(Radii.l),
      child: InkWell(
        borderRadius: BorderRadius.circular(Radii.l),
        onTap: () => showMemoryEditor(context, memory: m),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(Space.l, Space.m, Space.l, Space.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Highlighted(text: m.text, query: query, style: context.text.bodyMedium),
              const SizedBox(height: Space.xs),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    m.updatedAt.isAfter(m.savedAt.add(const Duration(minutes: 1)))
                        ? 'Updated ${DateFormat('d MMM').format(m.updatedAt)}'
                        : DateFormat('d MMM y').format(m.savedAt),
                    style: context.text.labelSmall,
                  ),
                  for (final t in m.tags)
                    GestureDetector(
                      onTap: () => onTag(t),
                      child: Text('#$t', style: context.text.labelSmall?.copyWith(color: AppColors.accent)),
                    ),
                  if (outOfPrompt)
                    Tooltip(
                      message: 'Only the newest memories go in each conversation. Edit this one to bring it back.',
                      child: Text('not in chats', style: context.text.labelSmall?.copyWith(color: AppColors.text3)),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Highlighted extends StatelessWidget {
  const _Highlighted({required this.text, required this.query, this.style});
  final String text;
  final String query;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    if (query.isEmpty) return Text(text, style: style);
    final lower = text.toLowerCase();
    final spans = <TextSpan>[];
    var at = 0;
    while (true) {
      final i = lower.indexOf(query, at);
      if (i < 0) break;
      spans
        ..add(TextSpan(text: text.substring(at, i)))
        ..add(TextSpan(text: text.substring(i, i + query.length), style: TextStyle(backgroundColor: AppColors.accentDim)));
      at = i + query.length;
    }
    spans.add(TextSpan(text: text.substring(at)));
    return Text.rich(TextSpan(children: spans), style: style);
  }
}

class _SuggestionCard extends ConsumerWidget {
  const _SuggestionCard({required this.suggestion});
  final MemorySuggestion suggestion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = suggestion;
    final store = ref.read(memorySuggestionsProvider.notifier);
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.s),
      child: Container(
        padding: const EdgeInsets.fromLTRB(Space.l, Space.m, Space.s, Space.xs),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(Radii.l),
          border: Border.all(color: AppColors.accent.withValues(alpha: 0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.text, style: context.text.bodyMedium),
            const SizedBox(height: 2),
            Text(
              ['Suggested ${DateFormat('d MMM, HH:mm').format(s.at)}', for (final t in s.tags) '#$t'].join(' · '),
              style: context.text.labelSmall,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () => store.dismiss(s.id), child: const Text('Dismiss')),
                TextButton(
                  onPressed: () async {
                    final ctrl = TextEditingController(text: s.text);
                    final text = await showDialog<String>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Edit, then keep'),
                        content: TextField(controller: ctrl, minLines: 2, maxLines: 6, autofocus: true),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                          FilledButton(onPressed: () => Navigator.pop(context, ctrl.text.trim()), child: const Text('Keep')),
                        ],
                      ),
                    );
                    if (text != null && text.isNotEmpty) await store.keep(s.id, text: text);
                  },
                  child: const Text('Edit'),
                ),
                FilledButton.tonal(onPressed: () => store.keep(s.id), child: const Text('Keep')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// What the assistant may save, and whether it asks first.
Future<void> showMemorySettings(BuildContext context) =>
    showFormSheet<void>(context, builder: (_) => const _MemorySettings());

class _MemorySettings extends ConsumerWidget {
  const _MemorySettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final n = ref.read(settingsProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('What gets saved', style: context.text.titleMedium),
        const SizedBox(height: Space.xs),
        Text(
          'Whatever the setting, nothing from other people\'s messages or automations is saved unless you ask, '
          'and passwords, codes and card numbers never are.',
          style: context.text.bodySmall,
        ),
        const SizedBox(height: Space.m),
        RadioGroup<String>(
          groupValue: s.memorySaving,
          onChanged: (v) => n.setMemorySaving(v ?? 'selective'),
          child: const Column(
            children: [
              RadioListTile(
                value: 'selective',
                title: Text('Lasting things only'),
                subtitle: Text('Preferences, facts about you and people close to you, standing requests. Skips passing details and near copies.'),
              ),
              RadioListTile(
                value: 'explicit',
                title: Text('Only when I say "remember"'),
                subtitle: Text('Nothing is saved unless you ask.'),
              ),
              RadioListTile(
                value: 'off',
                title: Text('Never'),
                subtitle: Text('The assistant doesn\'t save; you can still add memories here.'),
              ),
            ],
          ),
        ),
        SwitchListTile(
          title: const Text('Review before keeping'),
          subtitle: const Text('What the assistant wants to remember waits under Suggested until you keep it.'),
          value: s.memoryReview,
          onChanged: s.memorySaving == 'off' ? null : n.setMemoryReview,
        ),
      ],
    );
  }
}

/// Adds a memory, or edits [memory]: its text and tags, in a sheet.
Future<void> showMemoryEditor(BuildContext context, {MemoryItem? memory}) =>
    showFormSheet<void>(context, builder: (_) => _MemoryEditor(memory: memory));

class _MemoryEditor extends ConsumerStatefulWidget {
  const _MemoryEditor({this.memory});
  final MemoryItem? memory;

  @override
  ConsumerState<_MemoryEditor> createState() => _MemoryEditorState();
}

class _MemoryEditorState extends ConsumerState<_MemoryEditor> {
  late final _text = TextEditingController(text: widget.memory?.text ?? '');
  final _tag = TextEditingController();
  late final List<String> _tags = [...?widget.memory?.tags];

  static const _examples = [
    'Reply to my mom in Amharic',
    'I work 9 to 5 on weekdays',
    'Call me Dag',
    'Keep summaries under five bullets',
  ];

  @override
  void dispose() {
    _text.dispose();
    _tag.dispose();
    super.dispose();
  }

  void _addTag() {
    final t = _tag.text.trim().replaceAll('#', '').replaceAll(' ', '_');
    if (t.isNotEmpty && !_tags.contains(t)) setState(() => _tags.add(t));
    _tag.clear();
  }

  Future<void> _save() async {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    final store = ref.read(memoryProvider.notifier);
    final m = widget.memory;
    m == null ? await store.add(text, tags: _tags) : await store.update(m.id, content: text, tags: _tags);
    if (mounted) Navigator.pop(context);
  }

  Future<void> _forget() async {
    final m = widget.memory!;
    if (!await confirmDelete(context, title: 'Forget this?', message: 'The assistant won\'t know it any more.', action: 'Forget')) {
      return;
    }
    await ref.read(memoryProvider.notifier).remove(m.id);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.memory != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(Space.s),
              decoration: BoxDecoration(color: AppColors.accentDim, borderRadius: BorderRadius.circular(Radii.m)),
              child: Icon(editing ? Icons.edit_note_rounded : Icons.bookmark_add_outlined, color: AppColors.accent),
            ),
            const SizedBox(width: Space.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(editing ? 'Edit memory' : 'Remember', style: context.text.titleMedium),
                  Text(
                    editing
                        ? 'Saved ${DateFormat('d MMM y, HH:mm').format(widget.memory!.updatedAt)}'
                        : 'Part of every conversation, on this phone only',
                    style: context.text.bodySmall,
                  ),
                ],
              ),
            ),
            if (editing)
              IconButton(
                tooltip: 'Forget',
                icon: Icon(Icons.delete_outline_rounded, color: AppColors.danger),
                onPressed: _forget,
              ),
          ],
        ),
        const SizedBox(height: Space.l),
        TextField(
          controller: _text,
          autofocus: !editing,
          minLines: 3,
          maxLines: 8,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(hintText: 'What should the assistant remember?'),
        ),
        if (!editing && _text.text.isEmpty) ...[
          const SizedBox(height: Space.s),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final e in _examples)
                ActionChip(
                  label: Text(e),
                  onPressed: () => setState(() => _text.text = e),
                ),
            ],
          ),
        ],
        const SizedBox(height: Space.l),
        Text('TAGS', style: context.text.labelSmall),
        const SizedBox(height: Space.s),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (final t in _tags)
              InputChip(
                label: Text('#$t'),
                onDeleted: () => setState(() => _tags.remove(t)),
              ),
            SizedBox(
              width: 140,
              child: TextField(
                controller: _tag,
                decoration: const InputDecoration(hintText: 'Add a tag', isDense: true),
                onSubmitted: (_) => _addTag(),
              ),
            ),
          ],
        ),
        const SizedBox(height: Space.xl),
        FilledButton(
          onPressed: _text.text.trim().isEmpty ? null : _save,
          child: Text(editing ? 'Save' : 'Remember'),
        ),
      ],
    );
  }
}
