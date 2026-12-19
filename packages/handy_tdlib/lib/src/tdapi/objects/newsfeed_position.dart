part of '../tdapi.dart';

/// **NewsfeedPosition** *(newsfeedPosition)* - basic class
///
/// Describes a position in the newsfeed.
///
/// * [date]: Point in time (Unix timestamp) when the message was sent.
/// * [chatId]: Identifier of the channel chat that sent the message.
/// * [messageId]: Identifier of the message.
final class NewsfeedPosition extends TdObject {
  /// **NewsfeedPosition** *(newsfeedPosition)* - basic class
  ///
  /// Describes a position in the newsfeed.
  ///
  /// * [date]: Point in time (Unix timestamp) when the message was sent.
  /// * [chatId]: Identifier of the channel chat that sent the message.
  /// * [messageId]: Identifier of the message.
  const NewsfeedPosition({
    required this.date,
    required this.chatId,
    required this.messageId,
  });

  /// Point in time (Unix timestamp) when the message was sent
  final int date;

  /// Identifier of the channel chat that sent the message
  final int chatId;

  /// Identifier of the message
  final int messageId;

  /// Parse from a json
  factory NewsfeedPosition.fromJson(Map<String, dynamic> json) =>
      NewsfeedPosition(
        date: json['date'],
        chatId: json['chat_id'],
        messageId: json['message_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "date": date,
      "chat_id": chatId,
      "message_id": messageId,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [date]: Point in time (Unix timestamp) when the message was sent
  /// * [chat_id]: Identifier of the channel chat that sent the message
  /// * [message_id]: Identifier of the message
  NewsfeedPosition copyWith({
    int? date,
    int? chatId,
    int? messageId,
  }) =>
      NewsfeedPosition(
        date: date ?? this.date,
        chatId: chatId ?? this.chatId,
        messageId: messageId ?? this.messageId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedPosition';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
