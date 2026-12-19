part of '../tdapi.dart';

/// **GetBotProfileWidgetPublicData** *(getBotProfileWidgetPublicData)* - TDLib function
///
/// Returns the current public data of the profile widget of a bot. Must be called only if the widget is visible on the screen and asked to poll its public data.
///
/// * [botUserId]: Identifier of the bot.
///
/// [WidgetPublicData] is returned on completion.
final class GetBotProfileWidgetPublicData extends TdFunction {
  /// **GetBotProfileWidgetPublicData** *(getBotProfileWidgetPublicData)* - TDLib function
  ///
  /// Returns the current public data of the profile widget of a bot. Must be called only if the widget is visible on the screen and asked to poll its public data.
  ///
  /// * [botUserId]: Identifier of the bot.
  ///
  /// [WidgetPublicData] is returned on completion.
  const GetBotProfileWidgetPublicData({
    required this.botUserId,
  });

  /// Identifier of the bot
  final int botUserId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "bot_user_id": botUserId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [bot_user_id]: Identifier of the bot
  GetBotProfileWidgetPublicData copyWith({
    int? botUserId,
  }) =>
      GetBotProfileWidgetPublicData(
        botUserId: botUserId ?? this.botUserId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getBotProfileWidgetPublicData';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
