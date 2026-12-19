import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

// The MCP server's audit: every agent session (who, from where, how, for
// how long, what it loaded and called) and every event in it, including
// attempts refused for a wrong token. Kept on the phone across restarts, so
// the person can always see what agents on their computers did. The token
// is never written here.

/// What one audit event records.
enum McpAuditKind {
  connected('Connected'),
  refused('Refused'),
  call('Tool call'),
  discovery('Looked up tools'),
  loaded('Loaded tools'),
  disconnected('Disconnected');

  const McpAuditKind(this.label);
  final String label;
}

/// How a tool call ended.
enum McpCallOutcome {
  done('Done'),
  failed('Failed'),
  declined('Declined'),
  unavailable('Not available');

  const McpCallOutcome(this.label);
  final String label;
}

@immutable
class McpAuditEvent {
  const McpAuditEvent({
    required this.id,
    required this.at,
    required this.kind,
    required this.address,
    this.session,
    this.client,
    this.tool,
    this.toolLabel,
    this.arguments = '',
    this.result = '',
    this.outcome,
    this.durationMs,
    this.detail = '',
    this.acts = false,
  });

  final String id;
  final DateTime at;
  final McpAuditKind kind;

  /// Where it came from: 127.0.0.1 over USB, a local address over Wi-Fi.
  final String address;

  /// The session's audit id ([McpAuditSession.id]); none for refusals.
  final String? session;
  final String? client;
  final String? tool;
  final String? toolLabel;

  /// The call's arguments and result as JSON text, clipped.
  final String arguments;
  final String result;
  final McpCallOutcome? outcome;
  final int? durationMs;

  /// One line of context: why it was refused, which groups were loaded.
  final String detail;

  /// The tool sends, changes or deletes something.
  final bool acts;

  bool get trouble => kind == McpAuditKind.refused || (outcome != null && outcome != McpCallOutcome.done);

  /// The line shown in lists.
  String get title => switch (kind) {
    McpAuditKind.call => toolLabel ?? tool ?? 'Tool call',
    McpAuditKind.connected => 'Connected${client == null ? '' : ' · $client'}',
    McpAuditKind.disconnected => 'Disconnected${client == null ? '' : ' · $client'}',
    McpAuditKind.refused => 'Refused a connection from $address',
    McpAuditKind.discovery => toolLabel ?? 'Looked up tools',
    McpAuditKind.loaded => 'Loaded tools',
  };

  Map<String, dynamic> toJson() => {
    'id': id,
    'at': at.toIso8601String(),
    'kind': kind.name,
    'address': address,
    'session': ?session,
    'client': ?client,
    'tool': ?tool,
    'tool_label': ?toolLabel,
    if (arguments.isNotEmpty) 'args': arguments,
    if (result.isNotEmpty) 'result': result,
    'outcome': ?outcome?.name,
    'ms': ?durationMs,
    if (detail.isNotEmpty) 'detail': detail,
    if (acts) 'acts': true,
  };

  static McpAuditEvent? fromJson(Object? j) {
    if (j is! Map) return null;
    final kind = McpAuditKind.values.asNameMap()[j['kind']];
    final at = DateTime.tryParse('${j['at']}');
    if (kind == null || at == null) return null;
    return McpAuditEvent(
      id: '${j['id']}',
      at: at,
      kind: kind,
      address: '${j['address'] ?? ''}',
      session: j['session'] as String?,
      client: j['client'] as String?,
      tool: j['tool'] as String?,
      toolLabel: j['tool_label'] as String?,
      arguments: '${j['args'] ?? ''}',
      result: '${j['result'] ?? ''}',
      outcome: McpCallOutcome.values.asNameMap()[j['outcome']],
      durationMs: (j['ms'] as num?)?.toInt(),
      detail: '${j['detail'] ?? ''}',
      acts: j['acts'] == true,
    );
  }
}

/// One agent's session, from initialize to disconnect.
@immutable
class McpAuditSession {
  const McpAuditSession({
    required this.id,
    required this.client,
    required this.address,
    required this.transport,
    required this.startedAt,
    required this.lastSeen,
    this.version = '',
    this.protocol = '',
    this.endedAt,
    this.endReason,
    this.calls = 0,
    this.actions = 0,
    this.failed = 0,
    this.groups = const [],
    this.tools = const {},
  });

  /// The audit's own id for it, not the MCP session id (which works as a
  /// credential for the session, so it isn't kept).
  final String id;
  final String client;
  final String version;
  final String address;

  /// 'http' (Streamable HTTP) or 'sse' (the older HTTP+SSE).
  final String transport;
  final String protocol;
  final DateTime startedAt;
  final DateTime lastSeen;
  final DateTime? endedAt;
  final String? endReason;

  /// Tool calls (lookups excluded), calls that act, and calls that failed,
  /// were declined or weren't available.
  final int calls;
  final int actions;
  final int failed;

  /// Tool groups it loaded on top of the core ones.
  final List<String> groups;

  /// How often it called each tool.
  final Map<String, int> tools;

  String get label => version.isEmpty ? client : '$client $version';
  bool get usb => address == '127.0.0.1' || address == '::1' || address == '::ffff:127.0.0.1';
  String get via => usb ? 'USB' : 'Wi-Fi';
  String get transportLabel => transport == 'sse' ? 'HTTP+SSE' : 'Streamable HTTP';

  McpAuditSession copyWith({
    String? client,
    String? version,
    String? protocol,
    DateTime? lastSeen,
    DateTime? endedAt,
    String? endReason,
    int? calls,
    int? actions,
    int? failed,
    List<String>? groups,
    Map<String, int>? tools,
  }) => McpAuditSession(
    id: id,
    client: client ?? this.client,
    version: version ?? this.version,
    address: address,
    transport: transport,
    protocol: protocol ?? this.protocol,
    startedAt: startedAt,
    lastSeen: lastSeen ?? this.lastSeen,
    endedAt: endedAt ?? this.endedAt,
    endReason: endReason ?? this.endReason,
    calls: calls ?? this.calls,
    actions: actions ?? this.actions,
    failed: failed ?? this.failed,
    groups: groups ?? this.groups,
    tools: tools ?? this.tools,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'client': client,
    if (version.isNotEmpty) 'version': version,
    'address': address,
    'transport': transport,
    if (protocol.isNotEmpty) 'protocol': protocol,
    'started': startedAt.toIso8601String(),
    'seen': lastSeen.toIso8601String(),
    'ended': ?endedAt?.toIso8601String(),
    'end_reason': ?endReason,
    'calls': calls,
    'actions': actions,
    'failed': failed,
    if (groups.isNotEmpty) 'groups': groups,
    if (tools.isNotEmpty) 'tools': tools,
  };

  static McpAuditSession? fromJson(Object? j) {
    if (j is! Map) return null;
    final started = DateTime.tryParse('${j['started']}');
    if (started == null) return null;
    return McpAuditSession(
      id: '${j['id']}',
      client: '${j['client'] ?? 'MCP client'}',
      version: '${j['version'] ?? ''}',
      address: '${j['address'] ?? ''}',
      transport: '${j['transport'] ?? 'http'}',
      protocol: '${j['protocol'] ?? ''}',
      startedAt: started,
      lastSeen: DateTime.tryParse('${j['seen']}') ?? started,
      endedAt: DateTime.tryParse('${j['ended']}'),
      endReason: j['end_reason'] as String?,
      calls: (j['calls'] as num?)?.toInt() ?? 0,
      actions: (j['actions'] as num?)?.toInt() ?? 0,
      failed: (j['failed'] as num?)?.toInt() ?? 0,
      groups: [for (final g in (j['groups'] as List? ?? const [])) '$g'],
      tools: {
        for (final e in (j['tools'] as Map? ?? const {}).entries) '${e.key}': (e.value as num?)?.toInt() ?? 0,
      },
    );
  }
}

@immutable
class McpAudit {
  const McpAudit({this.sessions = const [], this.events = const [], this.loaded = false});

  /// Newest first.
  final List<McpAuditSession> sessions;
  final List<McpAuditEvent> events;
  final bool loaded;

  McpAuditSession? session(String id) => sessions.where((s) => s.id == id).firstOrNull;
  List<McpAuditEvent> eventsOf(String session) => [for (final e in events) if (e.session == session) e];
}

class McpAuditLog extends Notifier<McpAudit> {
  static const _key = 'mcp_audit_v1';
  static const _maxEvents = 1500;
  static const _maxSessions = 200;
  static const _clip = 4000;
  static const _uuid = Uuid();

  Timer? _saveSoon;

  /// The latest state, readable after disposal for the last write.
  McpAudit _latest = const McpAudit();

  @override
  set state(McpAudit value) {
    super.state = value;
    _latest = value;
  }

  @override
  McpAudit build() {
    unawaited(_load());
    ref.onDispose(() {
      if (_saveSoon?.isActive ?? false) {
        _saveSoon!.cancel();
        unawaited(_save());
      }
    });
    return const McpAudit();
  }

  Future<void> _load() async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString(_key);
      if (raw == null) {
        state = McpAudit(sessions: state.sessions, events: state.events, loaded: true);
        return;
      }
      final j = jsonDecode(raw) as Map;
      final sessions = [for (final s in (j['sessions'] as List? ?? const [])) ?McpAuditSession.fromJson(s)];
      final events = [for (final e in (j['events'] as List? ?? const [])) ?McpAuditEvent.fromJson(e)];
      // Sessions still open when the app last stopped ended with it.
      final closed = [
        for (final s in sessions) s.endedAt == null ? s.copyWith(endedAt: s.lastSeen, endReason: 'The app stopped') : s,
      ];
      // Anything recorded before loading finished comes first.
      state = McpAudit(sessions: [...state.sessions, ...closed], events: [...state.events, ...events], loaded: true);
    } catch (e) {
      debugPrint('[McpAudit] load: $e');
      state = McpAudit(sessions: state.sessions, events: state.events, loaded: true);
    }
  }

  Future<void> _save() async {
    final a = _latest;
    try {
      (await SharedPreferences.getInstance()).setString(
        _key,
        jsonEncode({
          'sessions': [for (final s in a.sessions) s.toJson()],
          'events': [for (final e in a.events) e.toJson()],
        }),
      );
    } catch (e) {
      debugPrint('[McpAudit] save: $e');
    }
  }

  /// Calls come in bursts: one write a moment after the last.
  void _persist() {
    _saveSoon?.cancel();
    _saveSoon = Timer(const Duration(milliseconds: 600), () => unawaited(_save()));
  }

  static String clip(String s) => s.length <= _clip ? s : '${s.substring(0, _clip)}…';

  void _set({List<McpAuditSession>? sessions, McpAuditEvent? add}) {
    final s = sessions ?? state.sessions;
    final e = add == null ? state.events : [add, ...state.events];
    state = McpAudit(
      sessions: s.length > _maxSessions ? s.sublist(0, _maxSessions) : s,
      events: e.length > _maxEvents ? e.sublist(0, _maxEvents) : e,
      loaded: state.loaded,
    );
    _persist();
  }

  /// An agent initialized: a new session. Returns its audit id.
  String sessionStarted({
    required String client,
    required String version,
    required String address,
    required String transport,
    required String protocol,
  }) {
    final now = DateTime.now();
    final s = McpAuditSession(
      id: _uuid.v4(),
      client: client,
      version: version,
      address: address,
      transport: transport,
      protocol: protocol,
      startedAt: now,
      lastSeen: now,
    );
    _set(
      sessions: [s, ...state.sessions],
      add: McpAuditEvent(
        id: _uuid.v4(),
        at: now,
        kind: McpAuditKind.connected,
        address: address,
        session: s.id,
        client: s.label,
        detail: '${s.via} · ${s.transportLabel}${protocol.isEmpty ? '' : ' · protocol $protocol'}',
      ),
    );
    return s.id;
  }

  /// A session ended: the agent closed it, the person disconnected it, it
  /// went quiet, or the server stopped.
  void sessionEnded(String id, String reason) {
    final s = state.session(id);
    if (s == null || s.endedAt != null) return;
    final now = DateTime.now();
    _set(
      sessions: [for (final x in state.sessions) x.id == id ? x.copyWith(endedAt: now, endReason: reason) : x],
      add: McpAuditEvent(
        id: _uuid.v4(),
        at: now,
        kind: McpAuditKind.disconnected,
        address: s.address,
        session: id,
        client: s.label,
        detail: reason,
      ),
    );
  }

  void seen(String id) {
    final s = state.session(id);
    if (s == null) return;
    // Often: kept in memory, written with the next event.
    state = McpAudit(
      sessions: [for (final x in state.sessions) x.id == id ? x.copyWith(lastSeen: DateTime.now()) : x],
      events: state.events,
      loaded: state.loaded,
    );
  }

  void refused(String address, String why) => _set(
    add: McpAuditEvent(id: _uuid.v4(), at: DateTime.now(), kind: McpAuditKind.refused, address: address, detail: why),
  );

  /// A lookup that runs nothing on the phone: listing groups, searching.
  void discovery(String session, String label, {String arguments = ''}) {
    final s = state.session(session);
    _set(
      add: McpAuditEvent(
        id: _uuid.v4(),
        at: DateTime.now(),
        kind: McpAuditKind.discovery,
        address: s?.address ?? '',
        session: session,
        client: s?.label,
        toolLabel: label,
        arguments: clip(arguments),
      ),
    );
  }

  void groupsLoaded(String session, List<String> groups) {
    final s = state.session(session);
    if (s == null || groups.isEmpty) return;
    _set(
      sessions: [
        for (final x in state.sessions) x.id == session ? x.copyWith(groups: {...x.groups, ...groups}.toList()) : x,
      ],
      add: McpAuditEvent(
        id: _uuid.v4(),
        at: DateTime.now(),
        kind: McpAuditKind.loaded,
        address: s.address,
        session: session,
        client: s.label,
        detail: groups.join(', '),
      ),
    );
  }

  void call(
    String session, {
    required String tool,
    required String toolLabel,
    required McpCallOutcome outcome,
    required bool acts,
    String arguments = '',
    String result = '',
    int? durationMs,
  }) {
    final s = state.session(session);
    final bad = outcome != McpCallOutcome.done;
    final event = McpAuditEvent(
      id: _uuid.v4(),
      at: DateTime.now(),
      kind: McpAuditKind.call,
      address: s?.address ?? '',
      session: session,
      client: s?.label,
      tool: tool,
      toolLabel: toolLabel,
      arguments: clip(arguments),
      result: clip(result),
      outcome: outcome,
      durationMs: durationMs,
      acts: acts,
    );
    if (s == null) return _set(add: event);
    _set(
      sessions: [
        for (final x in state.sessions)
          x.id == session
              ? x.copyWith(
                  lastSeen: DateTime.now(),
                  calls: x.calls + 1,
                  actions: x.actions + (acts && !bad ? 1 : 0),
                  failed: x.failed + (bad ? 1 : 0),
                  tools: {...x.tools, tool: (x.tools[tool] ?? 0) + 1},
                )
              : x,
      ],
      add: event,
    );
  }

  /// Everything, as JSON, for copying out.
  String export() => const JsonEncoder.withIndent('  ').convert({
    'sessions': [for (final s in state.sessions) s.toJson()],
    'events': [for (final e in state.events) e.toJson()],
  });

  Future<void> clear() async {
    _saveSoon?.cancel();
    // Sessions still open stay, so their later events have a home.
    state = McpAudit(sessions: [for (final s in state.sessions) if (s.endedAt == null) s], loaded: true);
    await _save();
  }
}

final mcpAuditProvider = NotifierProvider<McpAuditLog, McpAudit>(McpAuditLog.new);
