import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../app/theme.dart';
import '../chat/data/chat_controller.dart';
import '../settings/data/settings.dart';
import 'mcp_audit.dart';
import 'mcp_audit_screen.dart';
import 'mcp_server.dart';
import 'remote_agents_ui.dart';

/// Settings → MCP server, in four tabs: Overview (on/off, who is
/// connected), Connect (address, token, client setups), Access (approvals,
/// tools, network) and Audit (every session and call).
class McpServerScreen extends ConsumerStatefulWidget {
  const McpServerScreen({super.key});

  @override
  ConsumerState<McpServerScreen> createState() => _McpServerScreenState();
}

class _McpServerScreenState extends ConsumerState<McpServerScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 4, vsync: this);

  @override
  void initState() {
    super.initState();
    // The phone may have changed networks since the server started.
    Future.microtask(() => ref.read(mcpServerProvider.notifier).refreshAddresses());
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MCP server'),
        bottom: TabBar(
          controller: _tabs,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Connect'),
            Tab(text: 'Access'),
            Tab(text: 'Audit'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          _OverviewTab(onConnect: () => _tabs.animateTo(1), onAudit: () => _tabs.animateTo(3)),
          const _ConnectTab(),
          const _AccessTab(),
          const McpAuditView(),
        ],
      ),
    );
  }
}

// ---- shared pieces ----------------------------------------------------------

void _copy(BuildContext context, String text, String done) {
  Clipboard.setData(ClipboardData(text: text));
  showSnack(context, done, icon: Icons.copy_rounded);
}

/// A page of a tab: centred, at most 640 wide, scrolling.
class _Page extends StatelessWidget {
  const _Page({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 640),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(Space.l, Space.m, Space.l, Space.x4),
        children: children,
      ),
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header(this.text, {this.note});
  final String text;
  final String? note;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Space.xs, Space.xl, Space.xs, Space.s),
    child: Row(
      children: [
        Text(text.toUpperCase(), style: context.text.labelSmall),
        if (note != null) ...[
          const SizedBox(width: Space.s),
          Flexible(
            child: Text('· $note', overflow: TextOverflow.ellipsis, style: context.text.labelSmall?.copyWith(color: AppColors.text2)),
          ),
        ],
      ],
    ),
  );
}

class _Card extends StatelessWidget {
  const _Card({required this.children, this.padding});
  final List<Widget> children;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(Radii.l),
      border: Border.all(color: AppColors.line),
    ),
    clipBehavior: Clip.antiAlias,
    padding: padding,
    child: Material(
      type: MaterialType.transparency,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
    ),
  );
}

/// Rows of a card with a divider between each.
List<Widget> _divided(List<Widget> rows) => [
  for (final (i, r) in rows.indexed) ...[
    if (i > 0) const Divider(indent: 56),
    r,
  ],
];

/// A small rounded icon on a tinted square, for leading positions.
class _Badge extends StatelessWidget {
  const _Badge(this.icon, {this.color, this.size = 36});
  final IconData icon;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.tint;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: c.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(Radii.m)),
      child: Icon(icon, size: size * 0.55, color: c),
    );
  }
}

/// Shown on tabs that need the server on.
class _Off extends ConsumerWidget {
  const _Off({required this.what});
  final String what;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Center(
    child: Padding(
      padding: const EdgeInsets.all(Space.x4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Badge(Icons.power_settings_new_rounded, color: AppColors.text3, size: 56),
          const SizedBox(height: Space.l),
          Text('The server is off', style: context.text.titleMedium),
          const SizedBox(height: Space.xs),
          Text(what, textAlign: TextAlign.center, style: context.text.bodySmall),
          const SizedBox(height: Space.l),
          FilledButton.icon(
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Turn it on'),
            onPressed: () => ref.read(settingsProvider.notifier).setRemoteMcp(true),
          ),
        ],
      ),
    ),
  );
}

// ---- Overview ---------------------------------------------------------------

class _OverviewTab extends ConsumerWidget {
  const _OverviewTab({required this.onConnect, required this.onAudit});
  final VoidCallback onConnect;
  final VoidCallback onAudit;

  static String _time(DateTime t) => '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final m = ref.watch(mcpServerProvider);
    final audit = ref.watch(mcpAuditProvider);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final callsToday = audit.events.where((e) => e.kind == McpAuditKind.call && e.at.isAfter(today)).length;
    final failing = s.remoteMcp && m.error != null;
    final statusColor = !s.remoteMcp ? AppColors.text3 : (failing ? AppColors.danger : (m.running ? AppColors.success : AppColors.warning));
    final status = !s.remoteMcp ? 'Off' : (failing ? 'Couldn\'t start' : (m.running ? 'Running' : 'Starting…'));
    final detail = !s.remoteMcp
        ? 'Turn it on to let agents on your computer use this app\'s tools.'
        : failing
        ? m.error!
        : m.running
        ? 'Port ${m.port} · ${m.wifi ? 'Wi-Fi and USB' : 'USB only'}'
        : 'Opening port ${s.remoteMcpPort}';
    final approval = switch (s.remoteMcpApproval) {
      'ask' => 'Ask for each',
      'read' => 'Read only',
      _ => 'My settings',
    };

    Widget stat(String value, String label) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: context.text.titleLarge?.copyWith(fontFeatures: tabularFigures)),
          Text(label, style: context.text.labelSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );

    return _Page(
      children: [
        // The status card: on/off and the numbers that matter.
        Container(
          padding: const EdgeInsets.all(Space.l),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(Radii.xl),
            border: Border.all(color: s.remoteMcp && m.running ? AppColors.success.withValues(alpha: 0.35) : AppColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _Badge(Icons.lan_outlined, color: statusColor, size: 44),
                  const SizedBox(width: Space.m),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(width: 8, height: 8, decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle)),
                            const SizedBox(width: Space.s),
                            Text(status, style: context.text.titleMedium),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(detail, style: context.text.bodySmall?.copyWith(color: failing ? AppColors.danger : null)),
                      ],
                    ),
                  ),
                  Switch(value: s.remoteMcp, onChanged: (v) => ref.read(settingsProvider.notifier).setRemoteMcp(v)),
                ],
              ),
              if (s.remoteMcp) ...[
                const SizedBox(height: Space.l),
                const Divider(),
                const SizedBox(height: Space.m),
                Row(
                  children: [
                    stat('${m.clients.length}', m.clients.length == 1 ? 'agent connected' : 'agents connected'),
                    stat('$callsToday', 'calls today'),
                    stat(approval, 'approvals'),
                  ],
                ),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.xs, Space.m, Space.xs, 0),
          child: Text(
            'Claude Code, Codex, Cursor, VS Code, Claude Desktop and other MCP clients on your computer connect straight to this phone '
            'and use the app\'s tools with their own AI. Nothing is installed on the computer.',
            style: context.text.bodySmall,
          ),
        ),
        if (s.remoteMcp) ...[
          _Header('Connected agents', note: m.clients.isEmpty ? null : '${m.clients.length} now'),
          _Card(
            children: m.clients.isEmpty
                ? [
                    Padding(
                      padding: const EdgeInsets.all(Space.l),
                      child: Row(
                        children: [
                          _Badge(Icons.link_off_rounded, color: AppColors.text3),
                          const SizedBox(width: Space.m),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('No agents connected', style: context.text.titleSmall),
                                Text('Paste a setup into your agent to connect it.', style: context.text.bodySmall),
                              ],
                            ),
                          ),
                          TextButton(onPressed: onConnect, child: const Text('Set up')),
                        ],
                      ),
                    ),
                  ]
                : _divided([
                    for (final c in m.clients)
                      ListTile(
                        leading: _Badge(
                          c.transport == 'sse' ? Icons.stream_rounded : Icons.terminal_rounded,
                          color: c.deaf ? AppColors.warning : (c.available ? AppColors.success : AppColors.text3),
                        ),
                        title: Text(c.label, maxLines: 1, overflow: TextOverflow.ellipsis),
                        subtitle: Text(
                          [
                            c.address,
                            '${c.calls} call${c.calls == 1 ? '' : 's'}',
                            'since ${_time(c.connectedAt)}',
                            if (c.listening) 'listening',
                            if (c.deaf) 'tools only: can\'t receive messages',
                          ].join(' · '),
                          style: context.text.bodySmall,
                        ),
                        onTap: c.auditId == null ? null : () => openMcpSession(context, c.auditId!),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (c.deaf)
                              IconButton(
                                tooltip: 'Why it can\'t receive messages',
                                icon: Icon(Icons.info_outline_rounded, color: AppColors.warning),
                                onPressed: () => showChannelsHelp(context, agentDisplayName(c.name)),
                              ),
                            IconButton(
                              tooltip: 'Disconnect',
                              icon: const Icon(Icons.close_rounded),
                              onPressed: () => ref.read(mcpServerProvider.notifier).disconnect(c.id),
                            ),
                          ],
                        ),
                      ),
                  ]),
          ),
        ],
        const _Header('Shortcuts'),
        _Card(
          children: _divided([
            ListTile(
              leading: const _Badge(Icons.forum_outlined),
              title: const Text('Remote agents chat'),
              subtitle: Text('Their calls, approvals waiting for you, and a chat with the agent', style: context.text.bodySmall),
              trailing: Icon(Icons.chevron_right_rounded, color: AppColors.text3),
              onTap: () async {
                await ref.read(chatControllerProvider.notifier).openRemoteChat();
                if (context.mounted) Navigator.of(context).popUntil((r) => r.isFirst);
              },
            ),
            ListTile(
              leading: const _Badge(Icons.cable_rounded),
              title: const Text('Connect an agent'),
              subtitle: Text('Address, token and setups for each client', style: context.text.bodySmall),
              trailing: Icon(Icons.chevron_right_rounded, color: AppColors.text3),
              onTap: onConnect,
            ),
            ListTile(
              leading: const _Badge(Icons.fact_check_outlined),
              title: const Text('Audit'),
              subtitle: Text(
                '${audit.sessions.length} session${audit.sessions.length == 1 ? '' : 's'} · '
                '${audit.events.where((e) => e.kind == McpAuditKind.call).length} tool calls recorded',
                style: context.text.bodySmall,
              ),
              trailing: Icon(Icons.chevron_right_rounded, color: AppColors.text3),
              onTap: onAudit,
            ),
          ]),
        ),
      ],
    );
  }
}

// ---- Connect ----------------------------------------------------------------

class _ConnectTab extends ConsumerStatefulWidget {
  const _ConnectTab();

  @override
  ConsumerState<_ConnectTab> createState() => _ConnectTabState();
}

class _ConnectTabState extends ConsumerState<_ConnectTab> {
  bool _showToken = false;

  /// 'wifi' or 'usb': which address the setups use.
  String _via = 'wifi';

  /// The client whose setup is shown.
  int _client = 0;

  Future<void> _newToken(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Make a new token?'),
        content: const Text('Connected agents are disconnected, and each client needs the new token.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('New token')),
        ],
      ),
    );
    if (ok == true) await ref.read(settingsProvider.notifier).setRemoteMcpToken(newMcpToken());
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(settingsProvider);
    final m = ref.watch(mcpServerProvider);
    if (!s.remoteMcp) return const _Off(what: 'Turn the server on to see its address, the token and a setup for each client.');
    final port = s.remoteMcpPort;
    final via = s.remoteMcpWifi ? _via : 'usb';
    final host = via == 'usb' || m.addresses.isEmpty ? '127.0.0.1' : m.addresses.first;
    final url = 'http://${host.contains(':') ? '[$host]' : host}:$port/mcp';
    final token = s.remoteMcpToken;
    final setups = token.isEmpty ? const <_Setup>[] : _clientSetups(url, token);
    final setup = setups.isEmpty ? null : setups[_client.clamp(0, setups.length - 1)];

    return _Page(
      children: [
        const _Header('How the computer reaches the phone'),
        if (s.remoteMcpWifi)
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<String>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: 'wifi', icon: Icon(Icons.wifi_rounded), label: Text('Same Wi-Fi')),
                ButtonSegment(value: 'usb', icon: Icon(Icons.usb_rounded), label: Text('USB cable')),
              ],
              selected: {via},
              onSelectionChanged: (v) => setState(() => _via = v.first),
            ),
          )
        else
          Text('Wi-Fi is off under Access, so only USB works.', style: context.text.bodySmall),
        const SizedBox(height: Space.m),
        _Card(
          children: _divided([
            if (via == 'wifi' && m.addresses.isEmpty)
              ListTile(
                leading: _Badge(Icons.wifi_off_rounded, color: AppColors.warning),
                title: const Text('No local network address'),
                subtitle: Text('Join Wi-Fi (or turn on the hotspot), then refresh. USB works without one.', style: context.text.bodySmall),
                trailing: IconButton(
                  tooltip: 'Refresh',
                  icon: const Icon(Icons.refresh_rounded),
                  onPressed: () => ref.read(mcpServerProvider.notifier).refreshAddresses(),
                ),
              ),
            if (via == 'usb')
              _CopyRow(
                icon: Icons.usb_rounded,
                label: 'First, on the computer (USB debugging on)',
                value: 'adb forward tcp:$port tcp:$port',
              ),
            _CopyRow(
              icon: Icons.link_rounded,
              label: 'Server URL',
              value: url,
              note: via == 'wifi' && m.addresses.length > 1 ? 'Also: ${m.addresses.skip(1).join(', ')}' : null,
            ),
            ListTile(
              leading: const _Badge(Icons.key_rounded),
              title: const Text('Token'),
              subtitle: Text(
                token.isEmpty ? 'Made when the server starts' : (_showToken ? token : '•' * 20),
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12.5),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: _showToken ? 'Hide' : 'Show',
                    icon: Icon(_showToken ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                    onPressed: () => setState(() => _showToken = !_showToken),
                  ),
                  IconButton(
                    tooltip: 'Copy',
                    icon: const Icon(Icons.copy_rounded),
                    onPressed: token.isEmpty ? null : () => _copy(context, token, 'Token copied'),
                  ),
                  PopupMenuButton<String>(
                    tooltip: 'More',
                    onSelected: (_) => _newToken(context),
                    itemBuilder: (_) => const [PopupMenuItem(value: 'new', child: Text('Make a new token'))],
                  ),
                ],
              ),
            ),
          ]),
        ),
        if (setup != null) ...[
          const _Header('Set up a client', note: 'Pick yours, copy, paste'),
          Wrap(
            spacing: Space.s,
            runSpacing: Space.s,
            children: [
              for (final (i, c) in setups.indexed)
                ChoiceChip(
                  label: Text(c.short),
                  selected: setup == c,
                  onSelected: (_) => setState(() => _client = i),
                ),
            ],
          ),
          const SizedBox(height: Space.m),
          _Card(
            padding: const EdgeInsets.all(Space.l),
            children: [
              Text(setup.name, style: context.text.titleSmall),
              const SizedBox(height: 2),
              Text(setup.where, style: context.text.bodySmall),
              const SizedBox(height: Space.m),
              Container(
                padding: const EdgeInsets.all(Space.m),
                decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(Radii.m)),
                child: SelectableText(setup.text, style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
              ),
              const SizedBox(height: Space.m),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  icon: const Icon(Icons.copy_rounded, size: 18),
                  label: const Text('Copy setup'),
                  onPressed: () => _copy(context, setup.text, '${setup.short} setup copied'),
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.m),
          _Card(
            children: [
              ExpansionTile(
                leading: const _Badge(Icons.qr_code_2_rounded),
                shape: const Border(),
                collapsedShape: const Border(),
                title: const Text('QR code'),
                subtitle: Text('The URL with the token, for a client that scans', style: context.text.bodySmall),
                children: [
                  Center(
                    child: Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(Radii.m)),
                      padding: const EdgeInsets.all(Space.m),
                      child: QrImageView(data: '$url?token=$token', size: 220),
                    ),
                  ),
                  const SizedBox(height: Space.l),
                ],
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// A client and what to paste into it.
typedef _Setup = ({String short, String name, String where, String text});

List<_Setup> _clientSetups(String url, String token) {
  const encoder = JsonEncoder.withIndent('  ');
  final headers = {'Authorization': 'Bearer $token'};
  return [
    (
      short: 'Claude Code',
      name: 'Claude Code: your messages land in the session',
      where: 'Run in a terminal (Node 18+), then start Claude Code with the last line',
      text: 'curl -o triangle-channel.mjs ${url.replaceFirst(RegExp(r'/mcp$'), '/channel.mjs')}\n'
          'claude mcp add triangle -e TRIANGLE_URL=$url -e TRIANGLE_TOKEN=$token -- node "<full path to>/triangle-channel.mjs"\n'
          'claude --dangerously-load-development-channels server:triangle',
    ),
    (
      short: 'Claude Code (tools)',
      name: 'Claude Code, tools only',
      where: 'Run in a terminal',
      text: 'claude mcp add --transport http triangle $url --header "Authorization: Bearer $token"',
    ),
    (
      short: 'Codex',
      name: 'Codex CLI',
      where: '~/.codex/config.toml',
      text: '[mcp_servers.triangle]\nurl = "${_withToken(url, token)}"',
    ),
    (
      short: 'Cursor',
      name: 'Cursor',
      where: '~/.cursor/mcp.json',
      text: encoder.convert({
        'mcpServers': {
          'triangle': {'url': url, 'headers': headers},
        },
      }),
    ),
    (
      short: 'VS Code',
      name: 'VS Code',
      where: '.vscode/mcp.json',
      text: encoder.convert({
        'servers': {
          'triangle': {'type': 'http', 'url': url, 'headers': headers},
        },
      }),
    ),
    (
      short: 'Windsurf, Gemini',
      name: 'Windsurf, Gemini CLI and others',
      where: 'Their MCP settings file',
      text: encoder.convert({
        'mcpServers': {
          'triangle': {'serverUrl': url, 'httpUrl': url, 'headers': headers},
        },
      }),
    ),
    (
      short: 'Claude Desktop',
      name: 'Claude Desktop and clients without headers',
      where: 'Add a custom connector, or any URL field',
      text: _withToken(url, token),
    ),
    (
      short: 'Older (SSE)',
      name: 'Older clients (SSE)',
      where: 'For clients that only speak HTTP+SSE',
      text: _withToken(url.replaceFirst(RegExp(r'/mcp$'), '/sse'), token),
    ),
  ];
}

String _withToken(String url, String token) => url.replaceFirst(RegExp(r'/(mcp|sse)$'), '/\$1/$token');

class _CopyRow extends StatelessWidget {
  const _CopyRow({required this.icon, required this.label, required this.value, this.note});
  final IconData icon;
  final String label;
  final String value;
  final String? note;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: _Badge(icon),
    title: Text(label, style: context.text.bodySmall),
    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SelectableText(value, style: TextStyle(fontFamily: 'monospace', fontSize: 13, color: AppColors.text)),
        if (note != null) Text(note!, style: context.text.labelSmall),
      ],
    ),
    trailing: IconButton(
      tooltip: 'Copy',
      icon: const Icon(Icons.copy_rounded),
      onPressed: () => _copy(context, value, 'Copied'),
    ),
  );
}

// ---- Access -----------------------------------------------------------------

class _AccessTab extends ConsumerWidget {
  const _AccessTab();

  Future<void> _editPort(BuildContext context, WidgetRef ref, int port) async {
    final ctrl = TextEditingController(text: '$port');
    final v = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Port'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(helperText: '1024 to 65535'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, int.tryParse(ctrl.text)), child: const Text('Save')),
        ],
      ),
    );
    if (v == null || v < 1024 || v > 65535) return;
    await ref.read(settingsProvider.notifier).setRemoteMcpPort(v);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final ctl = ref.read(settingsProvider.notifier);

    Widget option(String value, IconData icon, String title, String subtitle) {
      final on = s.remoteMcpApproval == value;
      return ListTile(
        leading: _Badge(icon, color: on ? AppColors.tint : AppColors.text3),
        title: Text(title),
        subtitle: Text(subtitle, style: context.text.bodySmall),
        trailing: Icon(on ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded, color: on ? AppColors.accent : AppColors.text3),
        onTap: () => ctl.setRemoteMcpApproval(value),
      );
    }

    return _Page(
      children: [
        const _Header('What agents may do'),
        _Card(
          children: _divided([
            option('app', Icons.tune_rounded, 'Follow my approval settings',
                'As for the app\'s own assistant (Settings → Approvals): rules, holds and the content check apply.'),
            option('ask', Icons.front_hand_outlined, 'Ask for every action', 'Anything that sends, changes or deletes waits for a tap on the phone.'),
            option('read', Icons.visibility_outlined, 'Read only', 'Agents only get tools that read.'),
          ]),
        ),
        const _Header('Tools'),
        _Card(
          children: [
            SwitchListTile(
              secondary: const _Badge(Icons.handyman_outlined),
              title: const Text('List every tool at once'),
              subtitle: Text(
                s.remoteMcpAllTools
                    ? 'Agents see every tool that is on from the start. Their context fills faster.'
                    : 'Agents start with the core groups and load the rest as needed, which keeps their context small.',
                style: context.text.bodySmall,
              ),
              value: s.remoteMcpAllTools,
              onChanged: ctl.setRemoteMcpAllTools,
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.xs, Space.s, Space.xs, 0),
          child: Text('Which tools exist at all is set under Settings → Tools; switched-off tools are never offered.', style: context.text.bodySmall),
        ),
        const _Header('Network'),
        _Card(
          children: _divided([
            SwitchListTile(
              secondary: const _Badge(Icons.wifi_rounded),
              title: const Text('Allow Wi-Fi connections'),
              subtitle: Text('Computers on the same network can connect with the token. Off: only USB (adb forward).', style: context.text.bodySmall),
              value: s.remoteMcpWifi,
              onChanged: ctl.setRemoteMcpWifi,
            ),
            ListTile(
              leading: const _Badge(Icons.numbers_rounded),
              title: const Text('Port'),
              subtitle: Text('${s.remoteMcpPort}', style: context.text.bodySmall?.copyWith(fontFeatures: tabularFigures)),
              trailing: Icon(Icons.edit_outlined, color: AppColors.text3),
              onTap: () => _editPort(context, ref, s.remoteMcpPort),
            ),
          ]),
        ),
        const SizedBox(height: Space.l),
        Container(
          padding: const EdgeInsets.all(Space.l),
          decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(Radii.l)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.shield_outlined, size: 20, color: AppColors.text2),
              const SizedBox(width: Space.m),
              Expanded(
                child: Text(
                  'The server runs while the app is alive; "Keep running in the background" keeps it up with the screen off. '
                  'Only this phone and private network addresses are let in, and web pages are refused. Anyone with the token '
                  'on your network can use the tools you have on, within these settings: make a new token under Connect if it leaks.',
                  style: context.text.bodySmall,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
