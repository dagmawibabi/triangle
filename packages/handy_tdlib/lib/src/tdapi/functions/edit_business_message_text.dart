part of '../tdapi.dart';

/// **EditBusinessMessageText** *(editBusinessMessageText)* - TDLib function
///
/// Edits the text of a text or game message sent on behalf of a business account; for bots only.
///
/// * [businessConnectionId]: Unique identifier of the business connection on behalf of which the message was sent.
/// * [chatId]: The chat the message belongs to.
/// * [messageId]: Identifier of the message.
/// * [replyMarkup]: The new message reply markup; pass null if none *(optional)*.
/// * [inputMessageContent]: New text content of the message. Must be of the type inputMessageText or inputMessageRichMessage.
///
/// [BusinessMessage] is returned on completion.
final class EditBusinessMessageText extends TdFunction {
  /// **EditBusinessMessageText** *(editBusinessMessageText)* - TDLib function
  ///
  /// Edits the text of a text or game message sent on behalf of a business account; for bots only.
  ///
  /// * [businessConnectionId]: Unique identifier of the business connection on behalf of which the message was sent.
  /// * [chatId]: The chat the message belongs to.
  /// * [messageId]: Identifier of the message.
  /// * [replyMarkup]: The new message reply markup; pass null if none *(optional)*.
  /// * [inputMessageContent]: New text content of the message. Must be of the type inputMessageText or inputMessageRichMessage.
  ///
  /// [BusinessMessage] is returned on completion.
  const EditBusinessMessageText({
    required this.businessConnectionId,
    required this.chatId,
    required this.messageId,
    this.replyMarkup,
    required this.inputMessageContent,
  });

  /// Unique identifier of the business connection on behalf of which the message was sent
  final String businessConnectionId;

  /// The chat the message belongs to
  final int chatId;

  /// Identifier of the message
  final int messageId;

  /// The new message reply markup; pass null if none
  final ReplyMarkup? replyMarkup;

  /// New text content of the message. Must be of the type inputMessageText or inputMessageRichMessage
  final InputMessageContent inputMessageContent;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "business_connection_id": businessConnectionId,
      "chat_id": chatId,
      "message_id": messageId,
      "reply_markup": replyMarkup?.toJson(),
      "input_message_content": inputMessageContent.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [business_connection_id]: Unique identifier of the business connection on behalf of which the message was sent
  /// * [chat_id]: The chat the message belongs to
  /// * [message_id]: Identifier of the message
  /// * [reply_markup]: The new message reply markup; pass null if none
  /// * [input_message_content]: New text content of the message. Must be of the type inputMessageText or inputMessageRichMessage
  EditBusinessMessageText copyWith({
    String? businessConnectionId,
    int? chatId,
    int? messageId,
    ReplyMarkup? replyMarkup,
    InputMessageContent? inputMessageContent,
  }) =>
      EditBusinessMessageText(
        businessConnectionId: businessConnectionId ?? this.businessConnectionId,
        chatId: chatId ?? this.chatId,
        messageId: messageId ?? this.messageId,
        replyMarkup: replyMarkup ?? this.replyMarkup,
        inputMessageContent: inputMessageContent ?? this.inputMessageContent,
      );

  /// TDLib object type
  static const String defaultObjectId = 'editBusinessMessageText';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
