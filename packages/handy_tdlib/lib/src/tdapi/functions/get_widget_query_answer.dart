part of '../tdapi.dart';

/// **GetWidgetQueryAnswer** *(getWidgetQueryAnswer)* - TDLib function
///
/// Sends a widget query to a bot and returns an answer. Returns an error with code 502 if the bot fails to answer the query before the query timeout expires.
///
/// * [chatId]: Identifier of the chat with the message.
/// * [messageId]: Identifier of the widget message from which the query originated. The message must not be scheduled.
/// * [queryType]: Type of the query.
/// * [data]: Data of the query.
///
/// [WidgetQueryAnswer] is returned on completion.
final class GetWidgetQueryAnswer extends TdFunction {
  /// **GetWidgetQueryAnswer** *(getWidgetQueryAnswer)* - TDLib function
  ///
  /// Sends a widget query to a bot and returns an answer. Returns an error with code 502 if the bot fails to answer the query before the query timeout expires.
  ///
  /// * [chatId]: Identifier of the chat with the message.
  /// * [messageId]: Identifier of the widget message from which the query originated. The message must not be scheduled.
  /// * [queryType]: Type of the query.
  /// * [data]: Data of the query.
  ///
  /// [WidgetQueryAnswer] is returned on completion.
  const GetWidgetQueryAnswer({
    required this.chatId,
    required this.messageId,
    required this.queryType,
    required this.data,
  });

  /// Identifier of the chat with the message
  final int chatId;

  /// Identifier of the widget message from which the query originated. The message must not be scheduled
  final int messageId;

  /// Type of the query
  final WidgetQueryType queryType;

  /// Data of the query
  final String data;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "message_id": messageId,
      "query_type": queryType.toJson(),
      "data": data,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Identifier of the chat with the message
  /// * [message_id]: Identifier of the widget message from which the query originated. The message must not be scheduled
  /// * [query_type]: Type of the query
  /// * [data]: Data of the query
  GetWidgetQueryAnswer copyWith({
    int? chatId,
    int? messageId,
    WidgetQueryType? queryType,
    String? data,
  }) =>
      GetWidgetQueryAnswer(
        chatId: chatId ?? this.chatId,
        messageId: messageId ?? this.messageId,
        queryType: queryType ?? this.queryType,
        data: data ?? this.data,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getWidgetQueryAnswer';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
