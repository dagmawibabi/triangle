part of 'telegram_tools.dart';

// More Telegram Premium and Business: the account's Premium status and
// limits, Telegram's own AI (summaries, rewriting, fixing text), name and
// profile colors, folder tags, business chat links and start page, a
// channel's emoji status, and automatic translation in channels.

const _premiumLimitTypes = <String, td.PremiumLimitType>{
  'joined_groups_and_channels': td.PremiumLimitTypeSupergroupCount(),
  'pinned_chats': td.PremiumLimitTypePinnedChatCount(),
  'public_links': td.PremiumLimitTypeCreatedPublicChatCount(),
  'saved_gifs': td.PremiumLimitTypeSavedAnimationCount(),
  'favorite_stickers': td.PremiumLimitTypeFavoriteStickerCount(),
  'folders': td.PremiumLimitTypeChatFolderCount(),
  'chats_per_folder': td.PremiumLimitTypeChatFolderChosenChatCount(),
  'pinned_archived_chats': td.PremiumLimitTypePinnedArchivedChatCount(),
  'message_length': td.PremiumLimitTypeMessageTextLength(),
  'caption_length': td.PremiumLimitTypeCaptionLength(),
  'bio_length': td.PremiumLimitTypeBioLength(),
  'active_stories': td.PremiumLimitTypeActiveStoryCount(),
  'stories_per_week': td.PremiumLimitTypeWeeklyPostedStoryCount(),
  'story_caption_length': td.PremiumLimitTypeStoryCaptionLength(),
};

final _premiumMoreTools = <TelegramTool>[
  TelegramTool(
    name: 'premium_status',
    label: 'Checking Telegram Premium',
    category: ToolCategory.account,
    description:
        'Whether the account has Telegram Premium, what Premium includes, and the account\'s limits with and without '
        'it (folders, pinned chats, joined groups, caption and bio length, stories…). Use before a Premium-only action, '
        'or when the user asks what Premium would give them.',
    parameters: _obj({
      'limits': {'type': 'boolean', 'description': 'Include the limits table (default true).'},
    }),
  ),
  TelegramTool(
    name: 'telegram_summarize',
    label: 'Summarizing with Telegram',
    category: ToolCategory.messages,
    description:
        'Telegram\'s own AI summary of a long message (Telegram offers it on long posts; Premium has more uses). '
        'Optionally translated (language: a code such as "en" or "am") and in a tone. Doesn\'t use the app\'s AI keys.',
    parameters: _obj({
      'chat_id': {'type': 'integer', 'description': 'The chat.'},
      'message_id': {'type': 'integer', 'description': 'The message to summarize.'},
      'language': {'type': 'string', 'description': 'Translate the summary to this language code; empty keeps the original.'},
      'tone': {'type': 'string', 'enum': ['', 'formal', 'neutral', 'casual'], 'description': 'The summary\'s tone.'},
    }, ['chat_id', 'message_id']),
  ),
  TelegramTool(
    name: 'telegram_ai_rewrite',
    label: 'Rewriting with Telegram AI',
    category: ToolCategory.messages,
    description:
        'Rewrites text with Telegram\'s built-in AI: in another style (style: a name Telegram offers, such as "formal", '
        '"friendly", "short"; empty keeps it), translated (language code), with emoji added. Returns the text, sends '
        'nothing. Free users get a few a day; then it needs Premium.',
    parameters: _obj({
      'text': {'type': 'string', 'description': 'The text to rewrite.'},
      'style': {'type': 'string', 'description': 'A style name; empty keeps the style.'},
      'language': {'type': 'string', 'description': 'Translate to this language code; empty keeps the language.'},
      'add_emojis': {'type': 'boolean', 'description': 'Add emoji.'},
    }, ['text']),
  ),
  TelegramTool(
    name: 'telegram_ai_fix',
    label: 'Fixing text with Telegram AI',
    category: ToolCategory.messages,
    description:
        'Fixes spelling, grammar and punctuation with Telegram\'s built-in AI. Returns the fixed text and what changed; '
        'sends nothing.',
    parameters: _obj({
      'text': {'type': 'string', 'description': 'The text to fix.'},
    }, ['text']),
  ),
  TelegramTool(
    name: 'set_name_colors',
    label: 'Changing name colors',
    category: ToolCategory.media,
    requiresApproval: true,
    description:
        'Changes the color of the user\'s name in chats (accent_color_id, 0-6 for everyone, more with Premium) and of '
        'their profile page (profile_accent_color_id, Premium; -1 removes it), each optionally with a custom emoji '
        'pattern (Premium).',
    parameters: _obj({
      'accent_color_id': {'type': 'integer', 'description': 'Name color: 0 red, 1 orange, 2 violet, 3 green, 4 cyan, 5 blue, 6 pink; higher ids are two- and three-tone (Premium).'},
      'background_custom_emoji_id': {'type': 'string', 'description': 'A custom emoji drawn behind replies and link previews (Premium); "0" removes it.'},
      'profile_accent_color_id': {'type': 'integer', 'description': 'Profile page color (Premium); -1 removes it.'},
      'profile_background_custom_emoji_id': {'type': 'string', 'description': 'A custom emoji pattern on the profile page (Premium); "0" removes it.'},
    }),
  ),
  TelegramTool(
    name: 'set_folder_tags',
    label: 'Changing folder tags',
    category: ToolCategory.folders,
    requiresApproval: true,
    description: 'Shows or hides folder tags: each chat in the list shows which folders it is in (Premium).',
    parameters: _obj({
      'enabled': {'type': 'boolean', 'description': 'Show the tags.'},
    }, ['enabled']),
  ),
  TelegramTool(
    name: 'business_chat_links',
    label: 'Reading business chat links',
    category: ToolCategory.account,
    description:
        'The account\'s Telegram Business chat links: t.me links that open a chat with the user with a message already '
        'typed, with their titles and how often each was opened.',
    parameters: _obj({}),
  ),
  TelegramTool(
    name: 'save_business_chat_link',
    label: 'Saving a business chat link',
    category: ToolCategory.account,
    requiresApproval: true,
    description:
        'Makes a Telegram Business chat link (a t.me link that opens a chat with the user with text already typed), or '
        'changes one when link is given. title is only for the user.',
    parameters: _obj({
      'text': {'type': 'string', 'description': 'The message typed for whoever opens the link.'},
      'title': {'type': 'string', 'description': 'A name for the link, seen only by the user.'},
      'link': {'type': 'string', 'description': 'An existing link to change (from business_chat_links).'},
    }, ['text']),
  ),
  TelegramTool(
    name: 'delete_business_chat_link',
    label: 'Deleting a business chat link',
    category: ToolCategory.account,
    destructive: true,
    description: 'Deletes a Telegram Business chat link; it stops working.',
    parameters: _obj({
      'link': {'type': 'string', 'description': 'The link (from business_chat_links).'},
    }, ['link']),
  ),
  TelegramTool(
    name: 'set_business_start_page',
    label: 'Setting the business start page',
    category: ToolCategory.account,
    requiresApproval: true,
    description:
        'The Telegram Business start page: what people see in an empty chat with the user before writing (a title and '
        'message). Empty title and message remove it.',
    parameters: _obj({
      'title': {'type': 'string', 'description': 'The title, up to 32 characters.'},
      'message': {'type': 'string', 'description': 'The message, up to 70 characters.'},
    }),
  ),
  TelegramTool(
    name: 'set_chat_emoji_status',
    label: 'Setting a channel\'s emoji status',
    category: ToolCategory.chats,
    requiresApproval: true,
    description:
        'Sets the emoji status shown next to a channel\'s or group\'s name (for chats with enough boosts; the user must '
        'be an admin). Give custom_emoji_id or an emoji from list_emoji_statuses, optionally for some hours; clear '
        'removes it.',
    parameters: _obj({
      'chat_id': {'type': 'integer', 'description': 'The channel or group.'},
      'custom_emoji_id': {'type': 'string', 'description': 'The status\'s custom emoji id.'},
      'emoji': {'type': 'string', 'description': 'Or the plain emoji of a status from list_emoji_statuses.'},
      'hours': {'type': 'number', 'description': 'Remove it after this many hours; default keeps it.'},
      'clear': {'type': 'boolean', 'description': 'Remove the status.'},
    }, ['chat_id']),
  ),
  TelegramTool(
    name: 'set_auto_translation',
    label: 'Changing automatic translation',
    category: ToolCategory.chats,
    requiresApproval: true,
    description:
        'Turns automatic translation of a channel\'s posts on or off for its subscribers (the channel needs enough '
        'boosts; the user must be an admin).',
    parameters: _obj({
      'chat_id': {'type': 'integer', 'description': 'The channel.'},
      'enabled': {'type': 'boolean', 'description': 'Translate posts automatically.'},
    }, ['chat_id', 'enabled']),
  ),
];

const _premiumMoreToolPolicies = <String, ToolPolicy>{
  'premium_status': ToolPolicy(ToolAccess.read, needsTelegram: true),
  'telegram_summarize': ToolPolicy(ToolAccess.read, needsTelegram: true),
  'telegram_ai_rewrite': ToolPolicy(ToolAccess.read, needsTelegram: true),
  'telegram_ai_fix': ToolPolicy(ToolAccess.read, needsTelegram: true),
  'set_name_colors': ToolPolicy(ToolAccess.modify, needsTelegram: true),
  'set_folder_tags': ToolPolicy(ToolAccess.modify, needsTelegram: true),
  'business_chat_links': ToolPolicy(ToolAccess.read, needsTelegram: true),
  'save_business_chat_link': ToolPolicy(ToolAccess.modify, needsTelegram: true),
  'delete_business_chat_link': ToolPolicy(ToolAccess.destructive, needsTelegram: true),
  'set_business_start_page': ToolPolicy(ToolAccess.modify, needsTelegram: true),
  'set_chat_emoji_status': ToolPolicy(ToolAccess.modify, needsTelegram: true),
  'set_auto_translation': ToolPolicy(ToolAccess.modify, needsTelegram: true),
};

const _premiumMoreToolReferences = <String, ToolReference>{
  'premium_status': ToolReference(['premium', 'about', 'features', 'limits: limit, free, premium (and now, for this account)']),
  'telegram_summarize': ToolReference(['summary', 'chat', 'message_id'], limits: ['Only messages Telegram offers a summary for (long ones).']),
  'telegram_ai_rewrite': ToolReference(['text'], limits: ['A few a day without Premium.']),
  'telegram_ai_fix': ToolReference(['text', 'changed']),
  'set_name_colors': ToolReference(['accent_color_id', 'profile_accent_color_id', 'changed']),
  'set_folder_tags': ToolReference(['folder_tags']),
  'business_chat_links': ToolReference(['links: link, title, text, opened']),
  'save_business_chat_link': ToolReference(['link', 'title', 'text']),
  'delete_business_chat_link': ToolReference(['deleted']),
  'set_business_start_page': ToolReference(['start_page (title, message) or removed']),
  'set_chat_emoji_status': ToolReference(['chat', 'status', 'until']),
  'set_auto_translation': ToolReference(['chat', 'auto_translation']),
};

extension _PremiumMoreToolRuns on TelegramToolRunner {
  static String _snake(Object o) => o.runtimeType
      .toString()
      .replaceFirst(RegExp(r'^PremiumFeature'), '')
      .replaceAllMapped(RegExp(r'(?<=[a-z0-9])([A-Z])'), (m) => '_${m[1]}')
      .toLowerCase();

  /// Telegram's AI is out of free uses for now.
  static String _aiError(Object e) => '$e'.contains('AICOMPOSE_FLOOD_PREMIUM')
      ? 'Telegram\'s AI free uses are spent for now; it needs Telegram Premium to go on.'
      : '$e';

  int? _emojiId(Object? v) => v == null ? null : int.tryParse('$v'.trim());

  Future<ToolOutput>? _runPremiumMore(String name, Map<String, dynamic> args) => switch (name) {
    'premium_status' => () async {
      final premium = _store.me?.isPremium == true;
      String about = '';
      try {
        about = (await _client.send<td.PremiumState>(const td.GetPremiumState())).state.text;
      } catch (_) {}
      final features = await _client.send<td.PremiumFeatures>(const td.GetPremiumFeatures());
      return ToolOutput({
        'premium': premium,
        if (about.isNotEmpty) 'about': about,
        'features': [for (final f in features.features) _snake(f)],
        if (args['limits'] != false)
          'limits': [
            for (final e in _premiumLimitTypes.entries)
              if (features.limits.where((l) => l.type.runtimeType == e.value.runtimeType).firstOrNull case final l?)
                {'limit': e.key, 'free': l.defaultValue, 'premium': l.premiumValue, 'now': premium ? l.premiumValue : l.defaultValue},
          ],
      });
    }(),
    'telegram_summarize' => () async {
      final c = _requireChat(args);
      final id = (args['message_id'] as num?)?.toInt() ?? int.tryParse('${args['message_id']}');
      if (id == null) throw ArgumentError('Give message_id.');
      try {
        final s = await _client.send<td.FormattedText>(
          td.SummarizeMessage(
            chatId: c.id,
            messageId: id,
            translateToLanguageCode: '${args['language'] ?? ''}'.trim(),
            tone: '${args['tone'] ?? ''}'.trim(),
          ),
          limited: true,
        );
        return ToolOutput({'chat': c.title, 'message_id': id, 'summary': s.text});
      } catch (e) {
        return ToolOutput({'error': 'Telegram has no summary for this message: ${_aiError(e)}'});
      }
    }(),
    'telegram_ai_rewrite' => () async {
      final text = '${args['text'] ?? ''}'.trim();
      if (text.isEmpty) throw ArgumentError('Give the text to rewrite.');
      try {
        final r = await _client.send<td.FormattedText>(
          td.ComposeTextWithAi(
            text: td.FormattedText(text: text, entities: const []),
            translateToLanguageCode: '${args['language'] ?? ''}'.trim(),
            styleName: '${args['style'] ?? ''}'.trim(),
            addEmojis: args['add_emojis'] == true,
          ),
          limited: true,
        );
        return ToolOutput({'text': r.text});
      } catch (e) {
        return ToolOutput({'error': _aiError(e)});
      }
    }(),
    'telegram_ai_fix' => () async {
      final text = '${args['text'] ?? ''}'.trim();
      if (text.isEmpty) throw ArgumentError('Give the text to fix.');
      try {
        final r = await _client.send<td.FixedText>(td.FixTextWithAi(text: td.FormattedText(text: text, entities: const [])), limited: true);
        return ToolOutput({'text': r.text.text, 'changed': r.text.text != text});
      } catch (e) {
        return ToolOutput({'error': _aiError(e)});
      }
    }(),
    'set_name_colors' => () async {
      final me = _store.me;
      final premium = me?.isPremium == true;
      final changed = <String>[];
      final accent = (args['accent_color_id'] as num?)?.toInt();
      final bg = _emojiId(args['background_custom_emoji_id']);
      if (accent != null || bg != null) {
        if (bg != null && bg != 0 && !premium) return _needsPremium('An emoji pattern behind your name');
        await _client.send<td.Ok>(
          td.SetAccentColor(accentColorId: accent ?? me?.accentColorId ?? 0, backgroundCustomEmojiId: bg ?? me?.backgroundCustomEmojiId ?? 0),
          limited: true,
        );
        changed.add('name');
      }
      final profile = (args['profile_accent_color_id'] as num?)?.toInt();
      final profileBg = _emojiId(args['profile_background_custom_emoji_id']);
      if (profile != null || profileBg != null) {
        if (!premium) return _needsPremium('A profile color');
        await _client.send<td.Ok>(
          td.SetProfileAccentColor(
            profileAccentColorId: profile ?? me?.profileAccentColorId ?? -1,
            profileBackgroundCustomEmojiId: profileBg ?? me?.profileBackgroundCustomEmojiId ?? 0,
          ),
          limited: true,
        );
        changed.add('profile');
      }
      if (changed.isEmpty) throw ArgumentError('Give accent_color_id, profile_accent_color_id or an emoji pattern.');
      return ToolOutput({'accent_color_id': ?accent, 'profile_accent_color_id': ?profile, 'changed': changed});
    }(),
    'set_folder_tags' => () async {
      if (_store.me?.isPremium != true) return _needsPremium('Folder tags');
      final on = args['enabled'] == true;
      await _client.send<td.Ok>(td.ToggleChatFolderTags(areTagsEnabled: on), limited: true);
      return ToolOutput({'folder_tags': on});
    }(),
    'business_chat_links' => () async {
      final r = await _client.send<td.BusinessChatLinks>(const td.GetBusinessChatLinks());
      return ToolOutput({
        'links': [
          for (final l in r.links) {'link': l.link, if (l.title.isNotEmpty) 'title': l.title, 'text': l.text.text, 'opened': l.viewCount},
        ],
        if (r.links.isEmpty) 'note': 'No chat links yet; save_business_chat_link makes one (Telegram Business).',
      });
    }(),
    'save_business_chat_link' => () async {
      final text = '${args['text'] ?? ''}'.trim();
      if (text.isEmpty) throw ArgumentError('Give the text typed for whoever opens the link.');
      final info = td.InputBusinessChatLink(text: td.FormattedText(text: text, entities: const []), title: '${args['title'] ?? ''}'.trim());
      final existing = '${args['link'] ?? ''}'.trim();
      final l = existing.isEmpty
          ? await _client.send<td.BusinessChatLink>(td.CreateBusinessChatLink(linkInfo: info), limited: true)
          : await _client.send<td.BusinessChatLink>(td.EditBusinessChatLink(link: existing, linkInfo: info), limited: true);
      return ToolOutput({'link': l.link, if (l.title.isNotEmpty) 'title': l.title, 'text': l.text.text});
    }(),
    'delete_business_chat_link' => () async {
      final link = '${args['link'] ?? ''}'.trim();
      if (link.isEmpty) throw ArgumentError('Give the link to delete.');
      await _client.send<td.Ok>(td.DeleteBusinessChatLink(link: link), limited: true);
      return ToolOutput({'deleted': link});
    }(),
    'set_business_start_page' => () async {
      final title = '${args['title'] ?? ''}'.trim();
      final message = '${args['message'] ?? ''}'.trim();
      if (title.length > 32 || message.length > 70) throw ArgumentError('Keep the title to 32 characters and the message to 70.');
      await _client.send<td.Ok>(
        td.SetBusinessStartPage(
          startPage: title.isEmpty && message.isEmpty ? null : td.InputBusinessStartPage(title: title, message: message, sticker: null),
        ),
        limited: true,
      );
      return ToolOutput(title.isEmpty && message.isEmpty ? {'removed': true} : {'start_page': {'title': title, 'message': message}});
    }(),
    'set_chat_emoji_status' => () async {
      final c = _requireChat(args);
      if (args['clear'] == true) {
        await _client.send<td.Ok>(td.SetChatEmojiStatus(chatId: c.id, emojiStatus: null), limited: true);
        return ToolOutput({'chat': c.title, 'status': null});
      }
      var id = _emojiId(args['custom_emoji_id']);
      if (id == null && '${args['emoji'] ?? ''}'.isNotEmpty) {
        final list = (await _runPremium('list_emoji_statuses', const {})!).json['statuses'] as List;
        id = int.tryParse('${list.cast<Map>().where((s) => s['emoji'] == '${args['emoji']}').firstOrNull?['custom_emoji_id']}');
        if (id == null) return ToolOutput({'error': 'No status for ${args['emoji']}. Use one from list_emoji_statuses.'});
      }
      if (id == null) throw ArgumentError('Give custom_emoji_id or emoji, or clear.');
      final hours = (args['hours'] as num?)?.toDouble();
      final until = hours == null ? 0 : DateTime.now().add(Duration(minutes: (hours * 60).round())).millisecondsSinceEpoch ~/ 1000;
      await _client.send<td.Ok>(
        td.SetChatEmojiStatus(chatId: c.id, emojiStatus: td.EmojiStatus(type: td.EmojiStatusTypeCustomEmoji(customEmojiId: id), expirationDate: until)),
        limited: true,
      );
      return ToolOutput({'chat': c.title, 'status': '$id', if (until != 0) 'until': TelegramToolRunner._iso(until)});
    }(),
    'set_auto_translation' => () async {
      final c = _requireChat(args);
      final sg = switch (c.type) {
        td.ChatTypeSupergroup(:final supergroupId, isChannel: true) => supergroupId,
        _ => throw ArgumentError('Only channels can translate their posts automatically.'),
      };
      final on = args['enabled'] == true;
      await _client.send<td.Ok>(td.ToggleSupergroupHasAutomaticTranslation(supergroupId: sg, hasAutomaticTranslation: on), limited: true);
      return ToolOutput({'chat': c.title, 'auto_translation': on});
    }(),
    _ => null,
  };
}
