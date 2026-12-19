part of 'telegram_tools.dart';

// Exporting a chat, group or channel: its messages (and, if asked, their
// media) as a file to keep, like Telegram Desktop's "Export chat history",
// and a group's or channel's member list.

final _exportTools = <TelegramTool>[
  TelegramTool(
    name: 'export_chat',
    label: 'Exporting a chat',
    category: ToolCategory.chats,
    description:
        'Exports a chat, group or channel\'s message history to a file in Files, like Telegram Desktop\'s "Export chat '
        'history": every message with its date, sender, full text, media type and file name, replies, forwards, '
        'views and reactions. Formats: json (machine-readable, the default), html (readable in a browser), markdown or '
        'csv. Narrow it with since/until dates or a forum topic. With include_media, photos (or all media) are '
        'downloaded too and everything is packed in a .zip. Large chats take a while: Telegram is read 100 messages '
        'at a time. The result names the file, so send_message can share it.',
    parameters: _obj(
      {
        'chat_id': {'type': 'integer', 'description': 'The chat, group or channel (from list_chats).'},
        'format': {
          'type': 'string',
          'enum': ['json', 'html', 'markdown', 'csv'],
          'description': 'Default json.',
        },
        'limit': {'type': 'integer', 'description': 'Most messages to export, newest first; 1-50000, default 5000.'},
        'since': {'type': 'string', 'description': 'Only messages on or after this date (YYYY-MM-DD or ISO time).'},
        'until': {'type': 'string', 'description': 'Only messages before this date (YYYY-MM-DD or ISO time).'},
        'topic_id': {'type': 'integer', 'description': 'In a forum group, only this topic (from get_forum_topics).'},
        'include_media': {
          'type': 'string',
          'enum': ['none', 'photos', 'all'],
          'description': 'Download media into the export (zipped). Default none.',
        },
        'max_media_mb': {'type': 'integer', 'description': 'Stop downloading media past this total; 1-2000, default 200.'},
      },
      ['chat_id'],
    ),
  ),
  TelegramTool(
    name: 'export_chat_members',
    label: 'Exporting members',
    category: ToolCategory.members,
    description:
        'Exports the member list of a group (or a channel the user administers) to a CSV or JSON file in Files: '
        'user id, name, @username, role (owner, admin, member, restricted) and join date. Telegram shows at most about '
        '10,000 members of a big group, and only admins can list a channel\'s subscribers.',
    parameters: _obj(
      {
        'chat_id': {'type': 'integer', 'description': 'The group or channel.'},
        'format': {
          'type': 'string',
          'enum': ['csv', 'json'],
          'description': 'Default csv.',
        },
        'limit': {'type': 'integer', 'description': 'Most members; 1-10000, default 10000.'},
      },
      ['chat_id'],
    ),
  ),
];

const _exportToolPolicies = <String, ToolPolicy>{
  'export_chat': ToolPolicy(ToolAccess.read, needsTelegram: true),
  'export_chat_members': ToolPolicy(ToolAccess.read, needsTelegram: true),
};

const _exportToolReferences = <String, ToolReference>{
  'export_chat': ToolReference(
    ['file', 'path', 'format', 'chat', 'messages', 'from', 'to', 'media_files', 'media_skipped', 'note'],
    limits: ['Up to 50,000 messages per export; media stops at max_media_mb (default 200 MB).'],
  ),
  'export_chat_members': ToolReference(
    ['file', 'path', 'format', 'chat', 'members', 'note'],
    limits: ['Up to 10,000 members; channels need admin rights.'],
  ),
};

extension _ExportTools on TelegramToolRunner {
  Future<ToolOutput>? _runExport(String name, Map<String, dynamic> args) => switch (name) {
    'export_chat' => _exportChat(args),
    'export_chat_members' => _exportMembers(args),
    _ => null,
  };

  static DateTime? _date(Object? v) {
    final s = '${v ?? ''}'.trim();
    return s.isEmpty ? null : DateTime.tryParse(s);
  }

  static String _stamp(DateTime t) =>
      '${t.year}-${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}';

  /// The file a message carries, with a name to save it under; photos are
  /// their largest size.
  static (td.File, String)? _mediaOf(td.Message m, {required bool photosOnly}) {
    String n(String name, String fallback) => safeFileName(name.isEmpty ? fallback : name);
    final id = m.id;
    final r = switch (m.content) {
      td.MessagePhoto(:final photo) when photo.sizes.isNotEmpty =>
        ((photo.sizes.toList()..sort((a, b) => a.width.compareTo(b.width))).last.photo, 'photo_$id.jpg'),
      _ when photosOnly => null,
      td.MessageVideo(:final video) => (video.video, n(video.fileName, 'video_$id.mp4')),
      td.MessageDocument(:final document) => (document.document, n(document.fileName, 'file_$id')),
      td.MessageAudio(:final audio) => (audio.audio, n(audio.fileName, 'audio_$id.mp3')),
      td.MessageVoiceNote(:final voiceNote) => (voiceNote.voice, 'voice_$id.ogg'),
      td.MessageVideoNote(:final videoNote) => (videoNote.video, 'round_$id.mp4'),
      td.MessageAnimation(:final animation) => (animation.animation, n(animation.fileName, 'gif_$id.mp4')),
      td.MessageSticker(:final sticker) => (sticker.sticker, 'sticker_$id.webp'),
      _ => null,
    };
    return r;
  }

  /// One message as the export writes it: everything, unclipped.
  Map<String, dynamic> _exportRecord(td.Message m, ChatInfo c) {
    final g = gistOf(m.content);
    final info = m.interactionInfo;
    final forward = m.forwardInfo;
    return {
      'id': m.id,
      'date': TelegramToolRunner._iso(m.date),
      if (m.editDate > 0) 'edited': TelegramToolRunner._iso(m.editDate),
      if (_store.kindOf(c) != ChatKind.channel) 'from': m.isOutgoing ? 'You' : _store.senderName(m.senderId),
      if (m.senderId case td.MessageSenderUser(:final userId)) 'from_id': userId,
      'type': g.kind,
      if (g.text.isNotEmpty) 'text': g.text,
      if (g.detail != null && g.detail!.isNotEmpty) 'detail': g.detail,
      if (m.replyTo case td.MessageReplyToMessage(:final messageId) when messageId != 0) 'reply_to': messageId,
      if (forward != null) 'forwarded_from': _origin(forward.origin),
      if (m.isTopicMessage) 'topic_id': m.messageThreadId,
      if (info != null && info.viewCount > 0) 'views': info.viewCount,
      if (info != null && info.forwardCount > 0) 'forwards': info.forwardCount,
      if (info?.reactions?.reactions case final r? when r.isNotEmpty)
        'reactions': {
          for (final x in r)
            switch (x.type) {
              td.ReactionTypeEmoji(:final emoji) => emoji,
              td.ReactionTypePaid() => '⭐',
              _ => 'custom',
            }: x.totalCount,
        },
    };
  }

  Future<ToolOutput> _exportChat(Map<String, dynamic> args) async {
    final c = _requireChat(args);
    final format = '${args['format'] ?? 'json'}';
    final limit = TelegramToolRunner._int(args, 'limit', fallback: 5000, max: 50000);
    final since = _date(args['since']);
    final until = _date(args['until']);
    final topicId = TelegramToolRunner._intOrNull(args, 'topic_id');
    final media = '${args['include_media'] ?? 'none'}';
    final maxBytes = TelegramToolRunner._int(args, 'max_media_mb', fallback: 200, max: 2000) * 1024 * 1024;
    final after = since == null ? null : since.millisecondsSinceEpoch ~/ 1000;
    final before = until == null ? null : until.millisecondsSinceEpoch ~/ 1000;

    // Newest first, 100 at a time, from the end (or from the "until" date).
    final messages = <td.Message>[];
    var from = 0;
    if (before != null && topicId == null) {
      try {
        final m = await _client.send<td.Message>(td.GetChatMessageByDate(chatId: c.id, date: before), limited: true);
        from = m.id;
      } catch (_) {}
    }
    var done = false;
    while (!done && messages.length < limit) {
      final page = topicId == null
          ? (await _client.send<td.Messages>(
              td.GetChatHistory(chatId: c.id, fromMessageId: from, offset: 0, limit: 100, onlyLocal: false),
              limited: true,
            )).messages.whereType<td.Message>().toList()
          : (await topicPage(c.id, topicId, fromId: from, limit: 100)).where((m) => m.id != from).toList();
      if (page.isEmpty) break;
      for (final m in page) {
        if (before != null && m.date >= before) continue;
        if (after != null && m.date < after) {
          done = true;
          break;
        }
        messages.add(m);
        if (messages.length >= limit) break;
      }
      if (page.last.id == from) break;
      from = page.last.id;
    }
    // Oldest first in the file, as chat exports read.
    final ordered = messages.reversed.toList();
    final records = [for (final m in ordered) _exportRecord(m, c)];

    final stamp = _stamp(DateTime.now());
    final base = safeFileName('${c.title} $stamp', fallback: 'chat $stamp');
    final withMedia = media != 'none';
    final work = withMedia
        ? await Directory('${(await generatedDir(folder: 'exports')).path}/.$base-${DateTime.now().millisecondsSinceEpoch}').create(recursive: true)
        : null;

    // Media, into media/ beside the messages, until the size cap.
    var bytes = 0, saved = 0, skipped = 0;
    if (work != null) {
      final dir = await Directory('${work.path}/media').create();
      for (final (i, m) in ordered.indexed) {
        final f = _mediaOf(m, photosOnly: media == 'photos');
        if (f == null) continue;
        final (file, name) = f;
        final size = file.size > 0 ? file.size : file.expectedSize;
        if (bytes + size > maxBytes) {
          skipped++;
          continue;
        }
        try {
          var path = file.local.isDownloadingCompleted ? file.local.path : '';
          if (path.isEmpty || !File(path).existsSync()) {
            final got = await _client.send<td.File>(
              td.DownloadFile(fileId: file.id, priority: 8, offset: 0, limit: 0, synchronous: true),
              timeout: const Duration(minutes: 3),
            );
            path = got.local.isDownloadingCompleted ? got.local.path : '';
          }
          if (path.isEmpty) {
            skipped++;
            continue;
          }
          final out = await claimFile(dir, name);
          await File(path).copy(out.path);
          bytes += await out.length();
          saved++;
          records[i]['file'] = 'media/${out.uri.pathSegments.last}';
        } catch (_) {
          skipped++;
        }
      }
    }

    final chat = {
      'id': c.id,
      'title': c.title,
      'type': _store.kindOf(c).name,
    };
    final (ext, text) = switch (format) {
      'html' => ('html', _exportHtml(chat, records)),
      'markdown' => ('md', _exportMarkdown(chat, records)),
      'csv' => ('csv', _exportCsv(records)),
      _ => ('json', const JsonEncoder.withIndent('  ').convert({
        'chat': chat,
        'exported': DateTime.now().toIso8601String(),
        'messages': records,
      })),
    };

    File out;
    if (work != null) {
      await File('${work.path}/messages.$ext').writeAsString(text);
      out = await uniqueGeneratedFile('$base.zip', folder: 'exports');
      final encoder = ZipFileEncoder()..create(out.path);
      await encoder.addDirectory(work, includeDirName: false);
      await encoder.close();
      await work.delete(recursive: true);
    } else {
      out = await uniqueGeneratedFile('$base.$ext', folder: 'exports');
      await out.writeAsString(text);
    }

    return ToolOutput({
      'file': out.uri.pathSegments.last,
      'path': out.path,
      'format': withMedia ? '$format + media (zip)' : format,
      'chat': c.title,
      'messages': records.length,
      if (records.isNotEmpty) 'from': records.first['date'],
      if (records.isNotEmpty) 'to': records.last['date'],
      if (withMedia) 'media_files': saved,
      if (skipped > 0) 'media_skipped': skipped,
      if (messages.length >= limit) 'note': 'Stopped at $limit messages; raise limit or narrow with since/until for older ones.',
    });
  }

  static String _escape(String s) =>
      s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;');

  static String _exportHtml(Map<String, dynamic> chat, List<Map<String, dynamic>> records) {
    final b = StringBuffer()
      ..writeln('<!DOCTYPE html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width">')
      ..writeln('<title>${_escape('${chat['title']}')}</title><style>')
      ..writeln('body{font:15px/1.45 system-ui,sans-serif;max-width:760px;margin:0 auto;padding:16px;background:#f4f4f5;color:#18181b}')
      ..writeln('.m{background:#fff;border-radius:12px;padding:10px 14px;margin:8px 0;box-shadow:0 1px 2px #0001}')
      ..writeln('.h{color:#71717a;font-size:12px;margin-bottom:4px}.f{font-weight:600;color:#2563eb}')
      ..writeln('.t{white-space:pre-wrap;word-wrap:break-word}img{max-width:100%;border-radius:8px;margin-top:6px}')
      ..writeln('.x{color:#71717a;font-size:12px;margin-top:4px}</style></head><body>')
      ..writeln('<h1>${_escape('${chat['title']}')}</h1><p class="x">${records.length} messages</p>');
    for (final r in records) {
      final file = r['file'] as String?;
      b
        ..write('<div class="m" id="m${r['id']}"><div class="h">')
        ..write(r['from'] == null ? '' : '<span class="f">${_escape('${r['from']}')}</span> · ')
        ..write(_escape('${r['date']}'.replaceFirst('T', ' ')))
        ..write(r['reply_to'] == null ? '' : ' · <a href="#m${r['reply_to']}">reply</a>')
        ..write(r['forwarded_from'] == null ? '' : ' · forwarded from ${_escape('${r['forwarded_from']}')}')
        ..write('</div>');
      if (r['type'] != 'text') b.write('<div class="x">[${_escape('${r['type']}')}${r['detail'] == null ? '' : ': ${_escape('${r['detail']}')}'}]</div>');
      if (file != null) {
        b.write(file.endsWith('.jpg') || file.endsWith('.webp') ? '<img src="$file">' : '<div><a href="$file">${_escape(file)}</a></div>');
      }
      if (r['text'] != null) b.write('<div class="t">${_escape('${r['text']}')}</div>');
      final stats = [
        if (r['views'] != null) '${r['views']} views',
        if (r['reactions'] case final Map<String, dynamic> x) x.entries.map((e) => '${e.key} ${e.value}').join(' '),
      ];
      if (stats.isNotEmpty) b.write('<div class="x">${_escape(stats.join(' · '))}</div>');
      b.writeln('</div>');
    }
    b.writeln('</body></html>');
    return b.toString();
  }

  static String _exportMarkdown(Map<String, dynamic> chat, List<Map<String, dynamic>> records) {
    final b = StringBuffer()..writeln('# ${chat['title']}\n')..writeln('${records.length} messages\n');
    for (final r in records) {
      b.writeln('**${r['from'] ?? chat['title']}** · ${'${r['date']}'.replaceFirst('T', ' ')}'
          '${r['reply_to'] == null ? '' : ' · reply to #${r['reply_to']}'}'
          '${r['forwarded_from'] == null ? '' : ' · forwarded from ${r['forwarded_from']}'}  ');
      if (r['type'] != 'text') b.writeln('_[${r['type']}${r['detail'] == null ? '' : ': ${r['detail']}'}]_  ');
      if (r['file'] != null) b.writeln('[${r['file']}](${r['file']})  ');
      if (r['text'] != null) b.writeln('${r['text']}');
      b.writeln();
    }
    return b.toString();
  }

  static String _exportCsv(List<Map<String, dynamic>> records) {
    String cell(Object? v) {
      final s = v == null ? '' : (v is Map ? jsonEncode(v) : '$v');
      return '"${s.replaceAll('"', '""')}"';
    }

    const cols = ['id', 'date', 'edited', 'from', 'from_id', 'type', 'text', 'detail', 'reply_to', 'forwarded_from', 'topic_id', 'views', 'forwards', 'reactions', 'file'];
    return [cols.join(','), for (final r in records) cols.map((k) => cell(r[k])).join(',')].join('\n');
  }

  Future<ToolOutput> _exportMembers(Map<String, dynamic> args) async {
    final c = _requireChat(args);
    final format = '${args['format'] ?? 'csv'}';
    final limit = TelegramToolRunner._int(args, 'limit', fallback: 10000, max: 10000);
    final members = <Map<String, dynamic>>[];
    switch (c.type) {
      case td.ChatTypeSupergroup(:final supergroupId):
        for (var offset = 0; offset < limit;) {
          final r = await _client.send<td.ChatMembers>(
            td.GetSupergroupMembers(
              supergroupId: supergroupId,
              filter: const td.SupergroupMembersFilterRecent(),
              offset: offset,
              limit: (limit - offset).clamp(1, 200),
            ),
            limited: true,
          );
          if (r.members.isEmpty) break;
          for (final m in r.members) {
            members.add(_person(m.memberId, role: TelegramToolRunner._role(m.status), joined: m.joinedChatDate));
          }
          offset += r.members.length;
          if (offset >= r.totalCount) break;
        }
      case td.ChatTypeBasicGroup(:final basicGroupId):
        final info = await _client.send<td.BasicGroupFullInfo>(td.GetBasicGroupFullInfo(basicGroupId: basicGroupId), limited: true);
        for (final m in info.members.take(limit)) {
          members.add(_person(m.memberId, role: TelegramToolRunner._role(m.status), joined: m.joinedChatDate));
        }
      default:
        throw ArgumentError('${c.title} is not a group or channel, so it has no member list.');
    }
    final stamp = _stamp(DateTime.now());
    final base = safeFileName('${c.title} members $stamp', fallback: 'members $stamp');
    final String text;
    if (format == 'json') {
      text = const JsonEncoder.withIndent('  ').convert({'chat': c.title, 'members': members});
    } else {
      const cols = ['user_id', 'name', 'username', 'role', 'joined'];
      String cell(Object? v) => '"${'${v ?? ''}'.replaceAll('"', '""')}"';
      text = [cols.join(','), for (final m in members) cols.map((k) => cell(m[k])).join(',')].join('\n');
    }
    final out = await uniqueGeneratedFile('$base.${format == 'json' ? 'json' : 'csv'}', folder: 'exports');
    await out.writeAsString(text);
    return ToolOutput({
      'file': out.uri.pathSegments.last,
      'path': out.path,
      'format': format == 'json' ? 'json' : 'csv',
      'chat': c.title,
      'members': members.length,
      if (members.length >= limit) 'note': 'Stopped at $limit members; Telegram doesn\'t list more for big groups.',
    });
  }
}
