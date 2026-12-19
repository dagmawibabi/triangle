part of '../tdapi.dart';

/// **SetNewsfeedMessageInterest** *(setNewsfeedMessageInterest)* - TDLib function
///
/// Informs the server whether a recommended message from the newsfeed is interesting to the current user. The information is used to improve recommendations.
///
/// * [chatId]: Identifier of the channel chat that sent the message.
/// * [messageId]: Identifier of the message.
/// * [isInteresting]: Pass true if the message is interesting to the user; pass false if the message isn't interesting to the user.
///
/// [Ok] is returned on completion.
final class SetNewsfeedMessageInterest extends TdFunction {
  /// **SetNewsfeedMessageInterest** *(setNewsfeedMessageInterest)* - TDLib function
  ///
  /// Informs the server whether a recommended message from the newsfeed is interesting to the current user. The information is used to improve recommendations.
  ///
  /// * [chatId]: Identifier of the channel chat that sent the message.
  /// * [messageId]: Identifier of the message.
  /// * [isInteresting]: Pass true if the message is interesting to the user; pass false if the message isn't interesting to the user.
  ///
  /// [Ok] is returned on completion.
  const SetNewsfeedMessageInterest({
    required this.chatId,
    required this.messageId,
    required this.isInteresting,
  });

  /// Identifier of the channel chat that sent the message
  final int chatId;

  /// Identifier of the message
  final int messageId;

  /// Pass true if the message is interesting to the user; pass false if the message isn't interesting to the user
  final bool isInteresting;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "message_id": messageId,
      "is_interesting": isInteresting,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Identifier of the channel chat that sent the message
  /// * [message_id]: Identifier of the message
  /// * [is_interesting]: Pass true if the message is interesting to the user; pass false if the message isn't interesting to the user
  SetNewsfeedMessageInterest copyWith({
    int? chatId,
    int? messageId,
    bool? isInteresting,
  }) =>
      SetNewsfeedMessageInterest(
        chatId: chatId ?? this.chatId,
        messageId: messageId ?? this.messageId,
        isInteresting: isInteresting ?? this.isInteresting,
      );

  /// TDLib object type
  static const String defaultObjectId = 'setNewsfeedMessageInterest';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
