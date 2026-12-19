import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../chat/data/chat_controller.dart';
import '../settings/data/settings.dart';
import 'mcp_server.dart';

/// Settings → MCP server: turns the phone's MCP server on, shows where to
/// connect (Wi-Fi address or USB), the token, ready-to-paste setups for
/// common clients, and who is connected.
class McpServerScreen extends ConsumerStatefulWidget {
  const McpServerScreen({super.key});

  @override
  ConsumerState<McpServerScreen> createState() => _McpServerScreenState();
}

class _McpServerScreenState extends ConsumerState<McpServerScreen> {
  bool _showToken = false;

  /// 'wifi' or 'usb': which address the setups use.
  String _via = 'wifi';

  @override
  void initState() {
    super.initState();
    // The phone may have changed networks since the server started.
    Future.microtask(() => ref.read(mcpServerProvider.notifier).refreshAddresses());
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(settingsProvider);
    final m = ref.watch(mcpServerProvider);
    final theme = Theme.of(context);
    final port = s.remoteMcpPort;
    final via = s.remoteMcpWifi ? _via : 'usb';
    final host = via == 'usb' || m.addresses.isEmpty ? '127.0.0.1' : m.addresses.first;
    final url = 'http://${host.contains(':') ? '[$host]' : host}:$port/mcp';
    final token = s.remoteMcpToken;

    return Scaffold(
      appBar: AppBar(title: const Text('MCP server')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Text(
              'Coding agents and other MCP clients on your computer (Claude Code, Cursor, VS Code, Claude Desktop, Codex…) '
              'connect straight to this phone and use the app\'s tools with their own AI. Nothing is installed on the computer. '
              'Their calls show in the Remote agents chat, and actions wait there for your approval as your settings say.',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
          SwitchListTile(
            title: const Text('Run the MCP server'),
            subtitle: Text(
              !s.remoteMcp
                  ? 'Off'
                  : m.running
                  ? 'Listening on port ${m.port}${m.wifi ? ' · Wi-Fi and USB' : ' · USB only'}'
                  : (m.error ?? 'Starting…'),
              style: m.error != null && s.remoteMcp ? TextStyle(color: theme.colorScheme.error) : null,
            ),
            value: s.remoteMcp,
            onChanged: (v) => ref.read(settingsProvider.notifier).setRemoteMcp(v),
          ),
          if (s.remoteMcp) ...[
            SwitchListTile(
              title: const Text('Allow Wi-Fi connections'),
              subtitle: const Text('Computers on the same network can connect with the token. Off: only USB (adb forward).'),
              value: s.remoteMcpWifi,
              onChanged: (v) => ref.read(settingsProvider.notifier).setRemoteMcpWifi(v),
            ),
            ListTile(
              title: const Text('Port'),
              subtitle: Text('$port'),
              trailing: const Icon(Icons.edit_outlined),
              onTap: () => _editPort(context, port),
            ),
            const Divider(),
            _Header('Connect'),
            if (s.remoteMcpWifi)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'wifi', icon: Icon(Icons.wifi), label: Text('Same Wi-Fi')),
                    ButtonSegment(value: 'usb', icon: Icon(Icons.usb), label: Text('USB')),
                  ],
                  selected: {via},
                  onSelectionChanged: (v) => setState(() => _via = v.first),
                ),
              ),
            if (via == 'wifi' && m.addresses.isEmpty)
              ListTile(
                leading: const Icon(Icons.wifi_off),
                title: const Text('No local network address'),
                subtitle: const Text('Connect the phone to Wi-Fi (or turn on its hotspot), then refresh. USB works without one.'),
                trailing: IconButton(icon: const Icon(Icons.refresh), onPressed: () => ref.read(mcpServerProvider.notifier).refreshAddresses()),
              ),
            if (via == 'usb')
              _Copyable(
                label: 'On the computer, with the phone plugged in and USB debugging on',
                value: 'adb forward tcp:$port tcp:$port',
              ),
            _Copyable(label: 'Server URL', value: url),
            if (via == 'wifi' && m.addresses.length > 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Other addresses of this phone: ${m.addresses.skip(1).join(', ')}',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ListTile(
              title: const Text('Token'),
              subtitle: Text(
                token.isEmpty ? 'Made when the server starts' : (_showToken ? token : '•' * 16),
                style: const TextStyle(fontFamily: 'monospace'),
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
                  IconButton(
                    tooltip: 'New token',
                    icon: const Icon(Icons.autorenew_rounded),
                    onPressed: () => _newToken(context),
                  ),
                ],
              ),
            ),
            if (token.isNotEmpty) ...[
              _Header('Set up a client'),
              for (final c in _clientSetups(url, token)) _SetupTile(setup: c),
              ExpansionTile(
                leading: const Icon(Icons.qr_code_2_rounded),
                title: const Text('QR code'),
                subtitle: const Text('The URL with the token, for a client that scans'),
                children: [
                  Center(
                    child: Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(12),
                      child: QrImageView(data: '$url?token=$token', size: 220),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ],
            const Divider(),
            _Header('Approvals'),
            RadioGroup<String>(
              groupValue: s.remoteMcpApproval,
              onChanged: (v) => ref.read(settingsProvider.notifier).setRemoteMcpApproval(v ?? 'app'),
              child: const Column(
                children: [
                  RadioListTile(
                    value: 'app',
                    title: Text('Follow my approval settings'),
                    subtitle: Text('As for the app\'s own assistant (Settings → Approvals): rules, holds and the content check apply.'),
                  ),
                  RadioListTile(
                    value: 'ask',
                    title: Text('Ask for every action'),
                    subtitle: Text('Anything that sends, changes or deletes waits for a tap on the phone.'),
                  ),
                  RadioListTile(
                    value: 'read',
                    title: Text('Read only'),
                    subtitle: Text('Agents only get tools that read.'),
                  ),
                ],
              ),
            ),
            SwitchListTile(
              title: const Text('List every tool at once'),
              subtitle: const Text('Off: agents start with the core groups and load the rest as needed, which keeps their context small.'),
              value: s.remoteMcpAllTools,
              onChanged: (v) => ref.read(settingsProvider.notifier).setRemoteMcpAllTools(v),
            ),
            ListTile(
              leading: const Icon(Icons.forum_outlined),
              title: const Text('Open the Remote agents chat'),
              subtitle: const Text('Every call agents make, and the ones waiting for you'),
              onTap: () async {
                await ref.read(chatControllerProvider.notifier).openRemoteChat();
                if (context.mounted) Navigator.of(context).popUntil((r) => r.isFirst);
              },
            ),
            const Divider(),
            _Header('Connected'),
            if (m.clients.isEmpty)
              const ListTile(
                leading: Icon(Icons.link_off_rounded),
                title: Text('No agents connected'),
              ),
            for (final c in m.clients)
              ListTile(
                leading: Icon(c.transport == 'sse' ? Icons.stream_rounded : Icons.computer_rounded),
                title: Text(c.label),
                subtitle: Text('${c.address} · ${c.calls} call${c.calls == 1 ? '' : 's'} · since ${_time(c.connectedAt)}'),
                trailing: IconButton(
                  tooltip: 'Disconnect',
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => ref.read(mcpServerProvider.notifier).disconnect(c.id),
                ),
              ),
            if (m.log.isNotEmpty)
              ExpansionTile(
                leading: const Icon(Icons.history_rounded),
                title: const Text('Recent'),
                children: [
                  for (final l in m.log.take(30))
                    ListTile(dense: true, title: Text(l, style: theme.textTheme.bodySmall)),
                ],
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Text(
                'The server runs while the app is alive; "Keep running in the background" keeps it up with the screen off. '
                'Anyone with the token on your network can use the tools you have on, within your approval settings: '
                'make a new token if it leaks.',
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          ],
        ],
      ),
    );
  }

  static String _time(DateTime t) => '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  static void _copy(BuildContext context, String text, String done) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(done)));
  }

  Future<void> _editPort(BuildContext context, int port) async {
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
}

/// A client and what to paste into it.
typedef _Setup = ({String name, String where, String text});

List<_Setup> _clientSetups(String url, String token) {
  const encoder = JsonEncoder.withIndent('  ');
  final headers = {'Authorization': 'Bearer $token'};
  return [
    (
      name: 'Claude Code',
      where: 'Run in a terminal',
      text: 'claude mcp add --transport http triangle $url --header "Authorization: Bearer $token"',
    ),
    (
      name: 'Codex CLI',
      where: '~/.codex/config.toml',
      text: '[mcp_servers.triangle]\nurl = "${_withToken(url, token)}"',
    ),
    (
      name: 'Cursor',
      where: '~/.cursor/mcp.json',
      text: encoder.convert({
        'mcpServers': {
          'triangle': {'url': url, 'headers': headers},
        },
      }),
    ),
    (
      name: 'VS Code',
      where: '.vscode/mcp.json',
      text: encoder.convert({
        'servers': {
          'triangle': {'type': 'http', 'url': url, 'headers': headers},
        },
      }),
    ),
    (
      name: 'Windsurf, Gemini CLI and others',
      where: 'Their MCP settings file',
      text: encoder.convert({
        'mcpServers': {
          'triangle': {'serverUrl': url, 'httpUrl': url, 'headers': headers},
        },
      }),
    ),
    (
      name: 'Claude Desktop and clients without headers',
      where: 'Add a custom connector, or any URL field',
      text: _withToken(url, token),
    ),
    (
      name: 'Older clients (SSE)',
      where: 'For clients that only speak HTTP+SSE',
      text: _withToken(url.replaceFirst(RegExp(r'/mcp$'), '/sse'), token),
    ),
  ];
}

String _withToken(String url, String token) => url.replaceFirst(RegExp(r'/(mcp|sse)$'), '/\$1/$token');

class _SetupTile extends StatelessWidget {
  const _SetupTile({required this.setup});
  final _Setup setup;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ExpansionTile(
      title: Text(setup.name),
      subtitle: Text(setup.where),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SelectableText(setup.text, style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            icon: const Icon(Icons.copy_rounded, size: 18),
            label: const Text('Copy'),
            onPressed: () => _McpServerScreenState._copy(context, setup.text, '${setup.name} setup copied'),
          ),
        ),
      ],
    );
  }
}

class _Copyable extends StatelessWidget {
  const _Copyable({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(label),
    subtitle: SelectableText(value, style: const TextStyle(fontFamily: 'monospace')),
    trailing: IconButton(
      tooltip: 'Copy',
      icon: const Icon(Icons.copy_rounded),
      onPressed: () => _McpServerScreenState._copy(context, value, 'Copied'),
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
    child: Text(text, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Theme.of(context).colorScheme.primary)),
  );
}
