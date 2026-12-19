part of '../tdapi.dart';

/// **GetBotProfileWidgetQueryAnswer** *(getBotProfileWidgetQueryAnswer)* - TDLib function
///
/// Sends a profile widget query to a bot and returns an answer. Returns an error with code 502 if the bot fails to answer the query before the query timeout expires.
///
/// * [botUserId]: Identifier of the bot.
/// * [queryType]: Type of the query.
/// * [data]: Data of the query.
///
/// [WidgetQueryAnswer] is returned on completion.
final class GetBotProfileWidgetQueryAnswer extends TdFunction {
  /// **GetBotProfileWidgetQueryAnswer** *(getBotProfileWidgetQueryAnswer)* - TDLib function
  ///
  /// Sends a profile widget query to a bot and returns an answer. Returns an error with code 502 if the bot fails to answer the query before the query timeout expires.
  ///
  /// * [botUserId]: Identifier of the bot.
  /// * [queryType]: Type of the query.
  /// * [data]: Data of the query.
  ///
  /// [WidgetQueryAnswer] is returned on completion.
  const GetBotProfileWidgetQueryAnswer({
    required this.botUserId,
    required this.queryType,
    required this.data,
  });

  /// Identifier of the bot
  final int botUserId;

  /// Type of the query
  final WidgetQueryType queryType;

  /// Data of the query
  final String data;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "bot_user_id": botUserId,
      "query_type": queryType.toJson(),
      "data": data,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [bot_user_id]: Identifier of the bot
  /// * [query_type]: Type of the query
  /// * [data]: Data of the query
  GetBotProfileWidgetQueryAnswer copyWith({
    int? botUserId,
    WidgetQueryType? queryType,
    String? data,
  }) =>
      GetBotProfileWidgetQueryAnswer(
        botUserId: botUserId ?? this.botUserId,
        queryType: queryType ?? this.queryType,
        data: data ?? this.data,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getBotProfileWidgetQueryAnswer';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
