part of '../tdapi.dart';

/// **GetWidgetPublicData** *(getWidgetPublicData)* - TDLib function
///
/// Returns the current public data of a widget. Must be called only if the widget is visible on the screen and asked to poll its public data.
///
/// * [chatId]: Identifier of the chat with the message.
/// * [messageId]: Identifier of the widget message. The message must not be scheduled.
///
/// [WidgetPublicData] is returned on completion.
final class GetWidgetPublicData extends TdFunction {
  /// **GetWidgetPublicData** *(getWidgetPublicData)* - TDLib function
  ///
  /// Returns the current public data of a widget. Must be called only if the widget is visible on the screen and asked to poll its public data.
  ///
  /// * [chatId]: Identifier of the chat with the message.
  /// * [messageId]: Identifier of the widget message. The message must not be scheduled.
  ///
  /// [WidgetPublicData] is returned on completion.
  const GetWidgetPublicData({
    required this.chatId,
    required this.messageId,
  });

  /// Identifier of the chat with the message
  final int chatId;

  /// Identifier of the widget message. The message must not be scheduled
  final int messageId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "message_id": messageId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Identifier of the chat with the message
  /// * [message_id]: Identifier of the widget message. The message must not be scheduled
  GetWidgetPublicData copyWith({
    int? chatId,
    int? messageId,
  }) =>
      GetWidgetPublicData(
        chatId: chatId ?? this.chatId,
        messageId: messageId ?? this.messageId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getWidgetPublicData';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
