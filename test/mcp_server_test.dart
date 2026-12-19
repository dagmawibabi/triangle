import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:teleai/features/chat/data/chat_controller.dart';
import 'package:teleai/features/chat/domain/chat_models.dart';
import 'package:teleai/features/remote/mcp_audit.dart';
import 'package:teleai/features/remote/mcp_server.dart';
import 'package:teleai/features/settings/data/settings.dart';
import 'package:teleai/features/telegram/data/telegram_tools.dart';

const _token = 'test-token-123';
const _port = 18765;

class _Settings extends SettingsController {
  @override
  AppSettings build() => const AppSettings(
    loaded: true,
    remoteMcp: true,
    remoteMcpPort: _port,
    remoteMcpWifi: false,
    remoteMcpToken: _token,
  );
}

/// Stands in for the chat controller: two tools, and calls that echo.
class _Chat extends ChatController {
  final calls = <(String, Map<String, dynamic>, String)>[];

  @override
  ChatState build() => ChatState(conversation: Conversation(id: 'test'));

  @override
  List<TelegramTool> remoteTools() => [
    toolNamed('list_chats')!,
    toolNamed('send_message')!,
    // A group that isn't core, to load.
    for (final t in telegramTools)
      if (t.category == ToolCategory.stories) t,
  ];

  @override
  void remoteSessionStarted() {}

  final replies = <(String, String)>[];

  @override
  Future<void> remoteReply(String agent, String text) async => replies.add((agent, text));

  @override
  Future<ToolPart> runRemoteTool(String name, Map<String, dynamic> args, {required String client, String? session}) async {
    calls.add((name, args, client));
    return ToolPart(callId: 'c', name: name, arguments: jsonEncode(args))
      ..status = ToolStatus.done
      ..result = jsonEncode({'ran': name, 'args': args});
  }
}

Future<(int, Map<String, String>, String)> _send(
  String method,
  String path, {
  Object? body,
  Map<String, String> headers = const {},
  bool auth = true,
}) async {
  final client = HttpClient();
  try {
    final req = await client.openUrl(method, Uri.parse('http://127.0.0.1:$_port$path'));
    if (auth) req.headers.set('Authorization', 'Bearer $_token');
    req.headers.set('Accept', 'application/json, text/event-stream');
    headers.forEach(req.headers.set);
    if (body != null) {
      req.headers.contentType = ContentType.json;
      req.write(jsonEncode(body));
    }
    final res = await req.close();
    final text = await utf8.decoder.bind(res).join();
    final h = <String, String>{};
    res.headers.forEach((k, v) => h[k] = v.join(','));
    return (res.statusCode, h, text);
  } finally {
    client.close(force: true);
  }
}

Map<String, dynamic> _rpc(int id, String method, [Map<String, dynamic>? params]) => {
  'jsonrpc': '2.0',
  'id': id,
  'method': method,
  'params': ?params,
};

/// The JSON-RPC message in a reply, plain JSON or an event stream.
Map<String, dynamic> _message(String text) {
  if (text.trimLeft().startsWith('{')) return jsonDecode(text) as Map<String, dynamic>;
  final data = text.split('\n').where((l) => l.startsWith('data: ')).map((l) => l.substring(6)).toList();
  return jsonDecode(data.last) as Map<String, dynamic>;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ProviderContainer container;
  late _Chat chat;

  setUpAll(() async {
    // flutter_test answers every HTTP request with 400; this test talks to
    // a real server.
    HttpOverrides.global = null;
    SharedPreferences.setMockInitialValues({});
    container = ProviderContainer(
      overrides: [
        settingsProvider.overrideWith(_Settings.new),
        chatControllerProvider.overrideWith(() => chat = _Chat()),
      ],
    );
    container.read(chatControllerProvider);
    container.read(mcpServerProvider);
    for (var i = 0; i < 50 && !container.read(mcpServerProvider).running; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(container.read(mcpServerProvider).error, isNull);
    expect(container.read(mcpServerProvider).running, isTrue);
  });

  tearDownAll(() => container.dispose());

  test('refuses requests without the token', () async {
    final (status, _, _) = await _send('POST', '/mcp', body: _rpc(1, 'ping'), auth: false);
    expect(status, HttpStatus.unauthorized);
    final (wrong, _, _) = await _send('POST', '/mcp', body: _rpc(1, 'ping'), auth: false, headers: {'Authorization': 'Bearer nope'});
    expect(wrong, HttpStatus.unauthorized);
  });

  test('refuses cross-site browser requests', () async {
    final (status, _, _) = await _send('POST', '/mcp', body: _rpc(1, 'ping'), headers: {'Origin': 'https://evil.example'});
    expect(status, HttpStatus.forbidden);
  });

  test('a Streamable HTTP session: initialize, list, call, load a group', () async {
    final (status, headers, text) = await _send(
      'POST',
      '/mcp',
      body: _rpc(1, 'initialize', {
        'protocolVersion': '2025-06-18',
        'capabilities': {},
        'clientInfo': {'name': 'claude-code', 'version': '2.0.0'},
      }),
    );
    expect(status, HttpStatus.ok);
    final session = headers['mcp-session-id'];
    expect(session, isNotNull);
    final init = _message(text)['result'] as Map;
    expect(init['protocolVersion'], '2025-06-18');
    expect((init['capabilities'] as Map)['tools'], {'listChanged': true});
    expect((init['serverInfo'] as Map)['name'], 'triangle');

    final s = {'Mcp-Session-Id': session!};
    final (accepted, _, _) = await _send('POST', '/mcp', body: {'jsonrpc': '2.0', 'method': 'notifications/initialized'}, headers: s);
    expect(accepted, HttpStatus.accepted);
    expect(container.read(mcpServerProvider).clients.single.name, 'claude-code');

    // Core tools and the helpers; stories only once loaded.
    final (_, _, listed) = await _send('POST', '/mcp', body: _rpc(2, 'tools/list'), headers: s);
    final tools = [for (final t in (_message(listed)['result'] as Map)['tools'] as List) (t as Map)['name']];
    expect(tools, containsAll(['triangle_tool_groups', 'triangle_load_tools', 'triangle_search_tools', 'triangle_call', 'list_chats', 'send_message']));
    final story = telegramTools.firstWhere((t) => t.category == ToolCategory.stories).name;
    expect(tools, isNot(contains(story)));
    final send = ((_message(listed)['result'] as Map)['tools'] as List).cast<Map>().firstWhere((t) => t['name'] == 'send_message');
    expect((send['inputSchema'] as Map)['type'], 'object');
    expect((send['annotations'] as Map)['readOnlyHint'], isFalse);

    // A call runs through the app's tool path.
    final (_, _, called) = await _send(
      'POST',
      '/mcp',
      body: _rpc(3, 'tools/call', {
        'name': 'send_message',
        'arguments': {'chat_id': 1, 'text': 'hi'},
      }),
      headers: s,
    );
    final result = _message(called)['result'] as Map;
    expect(result['isError'], isFalse);
    expect(jsonDecode(((result['content'] as List).first as Map)['text'] as String), {
      'ran': 'send_message',
      'args': {'chat_id': 1, 'text': 'hi'},
    });
    expect(chat.calls.last.$3, 'claude-code');

    // The notification stream hears the tool list change.
    final stream = await HttpClient().openUrl('GET', Uri.parse('http://127.0.0.1:$_port/mcp'));
    stream.headers
      ..set('Authorization', 'Bearer $_token')
      ..set('Accept', 'text/event-stream')
      ..set('Mcp-Session-Id', session);
    final events = (await stream.close()).transform(utf8.decoder);
    final changed = Completer<void>();
    final sub = events.listen((chunk) {
      if (chunk.contains('notifications/tools/list_changed') && !changed.isCompleted) changed.complete();
    });
    await Future<void>.delayed(const Duration(milliseconds: 100));
    final (_, _, loaded) = await _send(
      'POST',
      '/mcp',
      body: _rpc(4, 'tools/call', {
        'name': 'triangle_load_tools',
        'arguments': {
          'groups': ['stories'],
        },
      }),
      headers: s,
    );
    final loadedJson = jsonDecode((((_message(loaded)['result'] as Map)['content'] as List).first as Map)['text'] as String) as Map;
    expect(loadedJson['loaded'], ['stories']);
    await changed.future.timeout(const Duration(seconds: 5));
    await sub.cancel();
    final (_, _, relisted) = await _send('POST', '/mcp', body: _rpc(5, 'tools/list'), headers: s);
    expect([for (final t in (_message(relisted)['result'] as Map)['tools'] as List) (t as Map)['name']], contains(story));

    // A tool that isn't available is an error, not a crash.
    final (_, _, missing) = await _send('POST', '/mcp', body: _rpc(6, 'tools/call', {'name': 'no_such_tool', 'arguments': {}}), headers: s);
    expect((_message(missing)['result'] as Map)['isError'], isTrue);

    // triangle_call runs any tool by name; search finds it.
    final (_, _, viaCall) = await _send(
      'POST',
      '/mcp',
      body: _rpc(7, 'tools/call', {
        'name': 'triangle_call',
        'arguments': {'name': 'list_chats', 'arguments': {'limit': 5}},
      }),
      headers: s,
    );
    expect((_message(viaCall)['result'] as Map)['isError'], isFalse);
    expect(chat.calls.last.$1, 'list_chats');
    final (_, _, found) = await _send('POST', '/mcp', body: _rpc(8, 'tools/call', {'name': 'triangle_search_tools', 'arguments': {'query': 'send message'}}), headers: s);
    expect((((_message(found)['result'] as Map)['content'] as List).first as Map)['text'], contains('send_message'));

    // Ending the session; using it again says to start over.
    final (deleted, _, _) = await _send('DELETE', '/mcp', headers: s);
    expect(deleted, HttpStatus.ok);
    final (gone, _, _) = await _send('POST', '/mcp', body: _rpc(9, 'ping'), headers: s);
    expect(gone, HttpStatus.notFound);
  });

  test('the token in the path works for clients without headers', () async {
    final (status, _, text) = await _send('POST', '/mcp/$_token', body: _rpc(1, 'ping'), auth: false);
    expect(status, HttpStatus.ok);
    expect(_message(text)['result'], <String, dynamic>{});
  });

  test('the older HTTP+SSE transport', () async {
    final client = HttpClient();
    final req = await client.openUrl('GET', Uri.parse('http://127.0.0.1:$_port/sse/$_token'));
    req.headers.set('Accept', 'text/event-stream');
    final lines = StreamController<String>.broadcast();
    final res = await req.close();
    final sub = res.transform(utf8.decoder).listen(lines.add);
    final endpoint = await lines.stream.firstWhere((c) => c.contains('event: endpoint')).timeout(const Duration(seconds: 5));
    final path = RegExp(r'data: (\S+)').firstMatch(endpoint)!.group(1)!;
    expect(path, startsWith('/messages?session_id='));
    final answer = lines.stream.firstWhere((c) => c.contains('"id":42'));
    final (status, _, _) = await _send('POST', path, body: _rpc(42, 'tools/list'), auth: false);
    expect(status, HttpStatus.accepted);
    expect(await answer.timeout(const Duration(seconds: 5)), contains('triangle_call'));
    await sub.cancel();
    client.close(force: true);
  });

  test('only this phone and private networks may connect', () {
    bool ok(String a, {bool wifi = true}) => mcpAllowedAddress(InternetAddress(a), wifi: wifi);
    expect(ok('127.0.0.1', wifi: false), isTrue);
    expect(ok('::1', wifi: false), isTrue);
    expect(ok('192.168.1.20', wifi: false), isFalse);
    expect(ok('192.168.1.20'), isTrue);
    expect(ok('10.0.0.5'), isTrue);
    expect(ok('172.20.1.1'), isTrue);
    expect(ok('100.101.1.1'), isTrue);
    expect(ok('::ffff:192.168.0.9'), isTrue);
    expect(ok('fd12::1'), isTrue);
    expect(ok('8.8.8.8'), isFalse);
    expect(ok('172.32.0.1'), isFalse);
    expect(ok('::ffff:8.8.8.8'), isFalse);
    expect(ok('2001:4860::8888'), isFalse);
  });

  test('the person and the agent talk in the Remote agents chat, and the audit records it', () async {
    expect(chat.remoteDelivery?.call('nobody', const []), isNull, reason: 'no agent yet: the phone\'s model answers');
    final (_, headers, init) = await _send(
      'POST',
      '/mcp',
      body: _rpc(1, 'initialize', {
        'protocolVersion': '2025-06-18',
        'capabilities': {},
        'clientInfo': {'name': 'talker', 'version': '1.0'},
      }),
    );
    final caps = _message(init)['result']['capabilities'] as Map;
    expect((caps['experimental'] as Map).containsKey('claude/channel'), isTrue);
    final sid = headers['mcp-session-id']!;
    final h = {'Mcp-Session-Id': sid};

    // The agent waits; the person types; the wait returns the message.
    final waiting = _send(
      'POST',
      '/mcp',
      headers: h,
      body: _rpc(2, 'tools/call', {
        'name': 'triangle_wait_for_message',
        'arguments': {'timeout_seconds': 10},
      }),
    );
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final reached = chat.remoteDelivery!('hello from the phone', const []);
    expect(reached!.agents, contains('talker'));
    expect(reached.listening, greaterThanOrEqualTo(1));
    final (_, _, got) = await waiting;
    final body = jsonDecode(((_message(got)['result'] as Map)['content'] as List).first['text'] as String) as Map;
    expect((body['messages'] as List).single['text'], 'hello from the phone');

    // Nothing waiting: a short wait comes back empty.
    final (_, _, empty) = await _send('POST', '/mcp', headers: h, body: _rpc(3, 'tools/call', {'name': 'triangle_wait_for_message', 'arguments': {'timeout_seconds': 0}}));
    expect(jsonDecode(((_message(empty)['result'] as Map)['content'] as List).first['text'] as String)['messages'], isEmpty);

    // The agent answers in the chat.
    await _send('POST', '/mcp', headers: h, body: _rpc(4, 'tools/call', {'name': 'triangle_reply', 'arguments': {'text': 'hi back'}}));
    expect(chat.replies.last, ('talker 1.0', 'hi back'));

    // The audit has the session and what happened in it.
    final audit = container.read(mcpAuditProvider);
    final session = audit.sessions.firstWhere((s) => s.client == 'talker');
    expect(session.version, '1.0');
    expect(session.protocol, '2025-06-18');
    expect(audit.eventsOf(session.id).map((e) => e.kind), containsAll([McpAuditKind.connected, McpAuditKind.call]));
    expect(audit.events.any((e) => e.kind == McpAuditKind.refused), isTrue, reason: 'the wrong-token test was refused');

    await _send('DELETE', '/mcp', headers: h);
    final ended = container.read(mcpAuditProvider).session(session.id)!;
    expect(ended.endReason, 'The agent closed it');
  });

  test('the phone picks the agent\'s model: known for Claude Code, reported by others, sent with each message', () async {
    Future<Map<String, String>> connect(String name) async {
      final (_, headers, _) = await _send(
        'POST',
        '/mcp',
        body: _rpc(1, 'initialize', {
          'protocolVersion': '2025-06-18',
          'capabilities': {},
          'clientInfo': {'name': name, 'version': '1'},
        }),
      );
      return {'Mcp-Session-Id': headers['mcp-session-id']!};
    }

    final server = container.read(mcpServerProvider.notifier);
    McpClient client(String name) => container.read(mcpServerProvider).clients.firstWhere((c) => c.name == name);

    // Claude Code's models are known without asking.
    final claude = await connect('claude-code (channel)');
    expect(agentDisplayName(client('claude-code (channel)').name), 'Claude Code');
    expect(client('claude-code (channel)').models.map((m) => m.id), containsAll(['opus', 'sonnet', 'haiku']));

    // Another agent reports its own.
    final other = await connect('codex-mcp-client');
    expect(client('codex-mcp-client').models, isEmpty);
    final (_, _, saved) = await _send(
      'POST',
      '/mcp',
      headers: other,
      body: _rpc(2, 'tools/call', {
        'name': 'triangle_set_models',
        'arguments': {
          'models': [
            {'id': 'model-a', 'label': 'Model A'},
            {'id': 'model-b'},
          ],
          'current': 'model-a',
        },
      }),
    );
    expect(jsonDecode(((_message(saved)['result'] as Map)['content'] as List).first['text'] as String)['saved'], 2);
    expect(client('codex-mcp-client').models.map((m) => m.label), ['Model A', 'model-b']);
    expect(client('codex-mcp-client').currentModel, 'model-a');

    // A pick goes to that agent alone, with every message after it.
    server.chooseModel(client('claude-code (channel)').id, 'sonnet');
    Future<List> inbox(Map<String, String> h, int id) async {
      final (_, _, got) = await _send('POST', '/mcp', headers: h, body: _rpc(id, 'tools/call', {'name': 'triangle_wait_for_message', 'arguments': {'timeout_seconds': 0}}));
      return jsonDecode(((_message(got)['result'] as Map)['content'] as List).first['text'] as String)['messages'] as List;
    }

    final notice = await inbox(claude, 3);
    expect(notice.single['from'], 'triangle');
    expect(notice.single['kind'], 'model');
    chat.remoteDelivery!('do the thing', const []);
    expect((await inbox(claude, 4)).single['model'], 'sonnet');
    expect((await inbox(other, 5)).single.containsKey('model'), isFalse);

    // The pick holds when the same kind of agent connects again.
    await _send('DELETE', '/mcp', headers: claude);
    await connect('claude-code (channel)');
    expect(client('claude-code (channel)').chosenModel, 'sonnet');
    server.chooseModel(client('claude-code (channel)').id, null);
    expect(client('claude-code (channel)').chosenModel, isNull);
  });

  test('a Claude Code started without channels is tools-only: not listening, and messages go to the phone\'s model', () async {
    final (_, started, _) = await _send(
      'POST',
      '/mcp',
      body: _rpc(1, 'initialize', {
        'protocolVersion': '2025-06-18',
        'capabilities': {
          'experimental': {
            'triangle/channel': {'delivers': false},
          },
        },
        'clientInfo': {'name': 'claude-code (channel)', 'version': '1'},
      }),
    );
    final server = container.read(mcpServerProvider.notifier);
    // Agents earlier tests left connected go, so only this one is there.
    for (final other in container.read(mcpServerProvider).clients.where((c) => c.id != started['mcp-session-id'])) {
      await server.disconnect(other.id);
    }
    final c = container.read(mcpServerProvider).clients.single;
    expect(c.deaf, isTrue);
    expect(c.available, isFalse);
    expect(server.agentAvailable, isFalse);
    // Nothing is handed to it: the phone's own model answers instead.
    expect(chat.remoteDelivery!('hello', const []), isNull);
    expect(c.inbox, isEmpty);
  });

  test('an agent disconnected on the phone stays off until it starts again', () async {
    mcpGoneDelay = Duration.zero;
    final (_, headers, _) = await _send(
      'POST',
      '/mcp',
      body: _rpc(1, 'initialize', {
        'protocolVersion': '2025-06-18',
        'capabilities': {},
        'clientInfo': {'name': 'claude-code (channel)', 'version': '1'},
      }),
    );
    final h = {'Mcp-Session-Id': headers['mcp-session-id']!};
    final server = container.read(mcpServerProvider.notifier);

    // It is listening when the person taps X: the wait ends at once.
    final waiting = _send('POST', '/mcp', headers: h, body: _rpc(2, 'tools/call', {'name': 'triangle_wait_for_message', 'arguments': {'timeout_seconds': 60}}));
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await server.disconnect(h['Mcp-Session-Id']!);
    final (_, _, waited) = await waiting.timeout(const Duration(seconds: 5));
    expect((_message(waited)['result'] as Map)['isError'], isTrue);

    // Its session is gone, not lost, so it isn't told to initialize again.
    final (status, _, _) = await _send('POST', '/mcp', headers: h, body: _rpc(3, 'tools/list', {}));
    expect(status, HttpStatus.gone);
    expect(container.read(mcpServerProvider).clients.where((c) => c.id == h['Mcp-Session-Id']), isEmpty);

    // Started again, it connects.
    final (again, _, _) = await _send(
      'POST',
      '/mcp',
      body: _rpc(4, 'initialize', {
        'protocolVersion': '2025-06-18',
        'capabilities': {},
        'clientInfo': {'name': 'claude-code (channel)', 'version': '1'},
      }),
    );
    expect(again, HttpStatus.ok);
  });
}
