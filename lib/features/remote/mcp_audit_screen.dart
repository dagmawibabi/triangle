import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../app/theme.dart';
import '../../core/widgets/app_sheet.dart';
import 'mcp_audit.dart';

enum _View {
  sessions('Sessions'),
  events('Everything');

  const _View(this.label);
  final String label;
}

enum _Filter {
  all('All'),
  calls('Tool calls'),
  connections('Connections'),
  refused('Refused'),
  trouble('Failed or declined');

  const _Filter(this.label);
  final String label;

  bool keeps(McpAuditEvent e) => switch (this) {
    _Filter.all => true,
    _Filter.calls => e.kind == McpAuditKind.call,
    _Filter.connections => e.kind == McpAuditKind.connected || e.kind == McpAuditKind.disconnected,
    _Filter.refused => e.kind == McpAuditKind.refused,
    _Filter.trouble => e.trouble,
  };
}

/// Every agent session on the MCP server, what each one did, and every
/// connection refused: kept on the phone. A page of its own; the MCP server
/// page shows the same [McpAuditView] as its Audit tab.
class McpAuditScreen extends StatelessWidget {
  const McpAuditScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('MCP audit')),
    body: const McpAuditView(),
  );
}

/// The audit: a week at a glance, then Sessions or Everything (filtered).
class McpAuditView extends ConsumerStatefulWidget {
  const McpAuditView({super.key});

  @override
  ConsumerState<McpAuditView> createState() => _McpAuditViewState();
}

class _McpAuditViewState extends ConsumerState<McpAuditView> {
  _View _view = _View.sessions;
  _Filter _filter = _Filter.all;

  Future<void> _menu(String v) async {
    if (v == 'copy') {
      await Clipboard.setData(ClipboardData(text: ref.read(mcpAuditProvider.notifier).export()));
      if (mounted) showSnack(context, 'Audit copied as JSON');
    } else if (v == 'clear') {
      final ok = await confirmDelete(
        context,
        title: 'Clear the MCP audit?',
        message: 'Every past session and event is removed. Agents connected now stay listed.',
        action: 'Clear',
      );
      if (ok) await ref.read(mcpAuditProvider.notifier).clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final audit = ref.watch(mcpAuditProvider);
    final week = DateTime.now().subtract(const Duration(days: 7));
    final recent = audit.events.where((e) => e.at.isAfter(week)).toList();
    final events = audit.events.where(_filter.keeps).toList();
    if (!audit.loaded) return const Center(child: CircularProgressIndicator());
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView(
              padding: const EdgeInsets.only(bottom: Space.xl),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(Space.l, Space.m, Space.l, Space.m),
                  child: _WeekCard(
                    events: recent,
                    sessions: audit.sessions.where((s) => s.startedAt.isAfter(week)).length,
                    menu: PopupMenuButton<String>(
                      tooltip: 'More',
                      icon: Icon(Icons.more_horiz_rounded, color: AppColors.text2),
                      onSelected: _menu,
                      itemBuilder: (_) => const [
                        PopupMenuItem(value: 'copy', child: Text('Copy as JSON')),
                        PopupMenuItem(value: 'clear', child: Text('Clear the audit')),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Space.l),
                  child: SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<_View>(
                      showSelectedIcon: false,
                      segments: [for (final v in _View.values) ButtonSegment(value: v, label: Text(v.label))],
                      selected: {_view},
                      onSelectionChanged: (v) => setState(() => _view = v.first),
                    ),
                  ),
                ),
                if (_view == _View.events)
                  SizedBox(
                    height: 48,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: Space.l, vertical: Space.s),
                      children: [
                        for (final f in _Filter.values)
                          Padding(
                            padding: const EdgeInsets.only(right: Space.s),
                            child: ChoiceChip(
                              label: Text(f.label),
                              selected: _filter == f,
                              onSelected: (_) => setState(() => _filter = f),
                            ),
                          ),
                      ],
                    ),
                  ),
                const SizedBox(height: Space.s),
                if (_view == _View.sessions) ...[
                  if (audit.sessions.isEmpty) const _Empty('No agent has connected yet.'),
                  for (final s in audit.sessions) _SessionTile(session: s),
                ] else ...[
                  if (events.isEmpty) const _Empty('Nothing here.'),
                  for (final e in events) EventTile(event: e, showClient: true),
                ],
                Padding(
                  padding: const EdgeInsets.fromLTRB(Space.l, Space.l, Space.l, 0),
                  child: Text(
                    'Kept on this phone: the last 200 sessions and 1,500 events, with each call\'s arguments and result (clipped). '
                    'The token is never recorded.',
                    style: context.text.bodySmall?.copyWith(color: AppColors.text3),
                  ),
                ),
              ],
            ),
      ),
    );
  }
}

class _WeekCard extends StatelessWidget {
  const _WeekCard({required this.events, required this.sessions, this.menu});
  final List<McpAuditEvent> events;
  final int sessions;
  final Widget? menu;

  @override
  Widget build(BuildContext context) {
    final calls = events.where((e) => e.kind == McpAuditKind.call).toList();
    final acted = calls.where((e) => e.acts && e.outcome == McpCallOutcome.done).length;
    final trouble = calls.where((e) => e.trouble).length;
    final refused = events.where((e) => e.kind == McpAuditKind.refused).length;
    Widget stat(String n, String label, Color color) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(n, style: context.text.titleLarge?.copyWith(color: color)),
          Text(label, style: context.text.labelSmall),
        ],
      ),
    );
    return Container(
      padding: EdgeInsets.fromLTRB(Space.l, menu == null ? Space.l : Space.xs, Space.xs, Space.l),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(Radii.l),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text('LAST 7 DAYS', style: context.text.labelSmall)),
              ?menu,
            ],
          ),
          const SizedBox(height: Space.s),
          Row(
            children: [
              stat('$sessions', 'sessions', AppColors.text),
              stat('${calls.length}', 'tool calls', AppColors.text),
              stat('$acted', 'changed something', acted > 0 ? AppColors.warning : AppColors.text),
              stat('${trouble + refused}', 'failed or refused', trouble + refused > 0 ? AppColors.danger : AppColors.text),
            ],
          ),
        ],
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(Space.xl),
    child: Center(child: Text(text, style: context.text.bodyMedium?.copyWith(color: AppColors.text3))),
  );
}

String _when(DateTime t) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final local = t.toLocal();
  if (local.isAfter(today)) return DateFormat.Hm().format(local);
  if (local.isAfter(today.subtract(const Duration(days: 6)))) return DateFormat('EEE HH:mm').format(local);
  return DateFormat('d MMM HH:mm').format(local);
}

String _span(Duration d) {
  if (d.inMinutes < 1) return '${d.inSeconds} s';
  if (d.inHours < 1) return '${d.inMinutes} min';
  if (d.inDays < 1) return '${d.inHours} h ${d.inMinutes % 60} min';
  return '${d.inDays} d ${d.inHours % 24} h';
}

class _SessionTile extends StatelessWidget {
  const _SessionTile({required this.session});
  final McpAuditSession session;

  @override
  Widget build(BuildContext context) {
    final s = session;
    final live = s.endedAt == null;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: live ? AppColors.success.withValues(alpha: 0.18) : AppColors.surface2,
        child: Icon(s.usb ? Icons.usb_rounded : Icons.wifi_rounded, color: live ? AppColors.success : AppColors.text2, size: 20),
      ),
      title: Text(s.label, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        [
          _when(s.startedAt),
          live ? 'connected now' : _span(s.endedAt!.difference(s.startedAt)),
          '${s.calls} call${s.calls == 1 ? '' : 's'}',
          if (s.failed > 0) '${s.failed} failed or declined',
        ].join(' · '),
        style: context.text.bodySmall,
      ),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => openMcpSession(context, s.id),
    );
  }
}

/// Opens one session's page: who, how, and everything it did.
void openMcpSession(BuildContext context, String id) =>
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => McpSessionScreen(id: id)));

class McpSessionScreen extends ConsumerWidget {
  const McpSessionScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audit = ref.watch(mcpAuditProvider);
    final s = audit.session(id);
    if (s == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Session')),
        body: Center(child: Text(audit.loaded ? 'This session is no longer in the audit.' : 'Loading…')),
      );
    }
    final events = audit.eventsOf(id);
    final tools = s.tools.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    Widget row(String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label, style: context.text.bodySmall)),
          Expanded(child: SelectableText(value)),
        ],
      ),
    );
    return Scaffold(
      appBar: AppBar(title: Text(s.label)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: Space.xl),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.l, Space.s, Space.l, Space.m),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                row('Agent', s.client),
                if (s.version.isNotEmpty) row('Version', s.version),
                row('From', '${s.address} (${s.via})'),
                row('Connection', s.transportLabel),
                if (s.protocol.isNotEmpty) row('MCP protocol', s.protocol),
                row('Started', DateFormat('d MMM y, HH:mm:ss').format(s.startedAt.toLocal())),
                row('Last active', DateFormat('d MMM y, HH:mm:ss').format(s.lastSeen.toLocal())),
                s.endedAt == null
                    ? row('Status', 'Connected now')
                    : row('Ended', '${DateFormat('d MMM y, HH:mm:ss').format(s.endedAt!.toLocal())} · ${s.endReason ?? ''}'),
                row('Tool calls', '${s.calls} (${s.actions} changed something, ${s.failed} failed, declined or unavailable)'),
                row('Groups loaded', s.groups.isEmpty ? 'Only the core ones' : s.groups.join(', ')),
              ],
            ),
          ),
          if (tools.isNotEmpty) ...[
            const _Header('Tools used'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.l),
              child: Wrap(
                spacing: Space.s,
                runSpacing: Space.s,
                children: [for (final t in tools) Chip(label: Text('${t.key} × ${t.value}'), visualDensity: VisualDensity.compact)],
              ),
            ),
          ],
          const _Header('Timeline'),
          if (events.isEmpty) const _Empty('Nothing recorded yet.'),
          for (final e in events) EventTile(event: e),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Space.l, Space.l, Space.l, Space.s),
    child: Text(text.toUpperCase(), style: context.text.labelSmall),
  );
}

IconData _icon(McpAuditEvent e) => switch (e.kind) {
  McpAuditKind.connected => Icons.link_rounded,
  McpAuditKind.disconnected => Icons.link_off_rounded,
  McpAuditKind.refused => Icons.gpp_bad_outlined,
  McpAuditKind.discovery => Icons.manage_search_rounded,
  McpAuditKind.loaded => Icons.playlist_add_rounded,
  McpAuditKind.call => switch (e.outcome) {
    McpCallOutcome.failed => Icons.error_outline_rounded,
    McpCallOutcome.declined => Icons.block_rounded,
    McpCallOutcome.unavailable => Icons.do_not_disturb_on_outlined,
    _ => e.acts ? Icons.edit_note_rounded : Icons.check_circle_outline_rounded,
  },
};

Color _color(McpAuditEvent e) => e.trouble
    ? AppColors.danger
    : e.kind == McpAuditKind.call && e.acts
    ? AppColors.warning
    : AppColors.text2;

class EventTile extends StatelessWidget {
  const EventTile({super.key, required this.event, this.showClient = false});
  final McpAuditEvent event;
  final bool showClient;

  @override
  Widget build(BuildContext context) {
    final e = event;
    return ListTile(
      dense: true,
      leading: Icon(_icon(e), color: _color(e)),
      title: Text(e.title, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        [
          _when(e.at),
          if (showClient && e.client != null) e.client!,
          if (e.outcome != null) e.outcome!.label,
          if (e.durationMs != null) '${(e.durationMs! / 1000).toStringAsFixed(1)} s',
          if (e.detail.isNotEmpty) e.detail,
        ].join(' · '),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: context.text.bodySmall,
      ),
      onTap: () => showAppSheet<void>(context, builder: (_, scroll) => _EventSheet(event: e, scroll: scroll)),
    );
  }
}

class _EventSheet extends StatelessWidget {
  const _EventSheet({required this.event, required this.scroll});
  final McpAuditEvent event;
  final ScrollController scroll;

  static String _pretty(String raw) {
    if (raw.isEmpty) return '';
    try {
      return const JsonEncoder.withIndent('  ').convert(jsonDecode(raw));
    } catch (_) {
      return raw;
    }
  }

  @override
  Widget build(BuildContext context) {
    final e = event;
    Widget row(String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 110, child: Text(label, style: context.text.bodySmall)),
          Expanded(child: SelectableText(value)),
        ],
      ),
    );
    Widget code(String title, String raw) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: context.text.labelSmall)),
            IconButton(
              tooltip: 'Copy',
              icon: const Icon(Icons.copy_rounded, size: 18),
              onPressed: () => Clipboard.setData(ClipboardData(text: _pretty(raw))),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(Space.m),
          decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(Radii.m)),
          child: SelectableText(_pretty(raw), style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
        ),
        const SizedBox(height: Space.m),
      ],
    );
    return ListView(
      controller: scroll,
      padding: const EdgeInsets.fromLTRB(Space.xl, 0, Space.xl, Space.xl),
      children: [
        Text(e.title, style: context.text.titleLarge),
        const SizedBox(height: Space.m),
        row('What', e.kind.label),
        row('When', DateFormat('d MMM y, HH:mm:ss').format(e.at.toLocal())),
        if (e.client != null) row('Agent', e.client!),
        if (e.address.isNotEmpty) row('From', e.address),
        if (e.tool != null) row('Tool', e.tool!),
        if (e.kind == McpAuditKind.call) row('Kind', e.acts ? 'Sends, changes or deletes' : 'Reads'),
        if (e.outcome != null) row('Outcome', e.outcome!.label),
        if (e.durationMs != null) row('Took', '${(e.durationMs! / 1000).toStringAsFixed(2)} s'),
        if (e.detail.isNotEmpty) row('Detail', e.detail),
        const SizedBox(height: Space.m),
        if (e.arguments.isNotEmpty) code('ARGUMENTS', e.arguments),
        if (e.result.isNotEmpty) code('RESULT', e.result),
        if (e.session != null)
          Builder(
            builder: (context) => Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                icon: const Icon(Icons.timeline_rounded),
                label: const Text('Open the session'),
                onPressed: () {
                  final nav = Navigator.of(context)..pop();
                  nav.push(MaterialPageRoute<void>(builder: (_) => McpSessionScreen(id: e.session!)));
                },
              ),
            ),
          ),
      ],
    );
  }
}
