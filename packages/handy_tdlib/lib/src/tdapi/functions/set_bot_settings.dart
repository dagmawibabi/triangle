part of '../tdapi.dart';

/// **SetBotSettings** *(setBotSettings)* - TDLib function
///
/// Changes settings of a bot. Can be called only if userTypeBot.can_be_edited == true.
///
/// * [botUserId]: Identifier of the target bot.
/// * [settings]: The new settings of the bot; settings that aren't specified remain unchanged.
///
/// [Ok] is returned on completion.
final class SetBotSettings extends TdFunction {
  /// **SetBotSettings** *(setBotSettings)* - TDLib function
  ///
  /// Changes settings of a bot. Can be called only if userTypeBot.can_be_edited == true.
  ///
  /// * [botUserId]: Identifier of the target bot.
  /// * [settings]: The new settings of the bot; settings that aren't specified remain unchanged.
  ///
  /// [Ok] is returned on completion.
  const SetBotSettings({
    required this.botUserId,
    required this.settings,
  });

  /// Identifier of the target bot
  final int botUserId;

  /// The new settings of the bot; settings that aren't specified remain unchanged
  final List<BotSetting> settings;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "bot_user_id": botUserId,
      "settings": settings.map((i) => i.toJson()).toList(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [bot_user_id]: Identifier of the target bot
  /// * [settings]: The new settings of the bot; settings that aren't specified remain unchanged
  SetBotSettings copyWith({
    int? botUserId,
    List<BotSetting>? settings,
  }) =>
      SetBotSettings(
        botUserId: botUserId ?? this.botUserId,
        settings: settings ?? this.settings,
      );

  /// TDLib object type
  static const String defaultObjectId = 'setBotSettings';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
