part of '../tdapi.dart';

/// **EditMessageWidgetData** *(editMessageWidgetData)* - TDLib function
///
/// Edits data of a widget sent by the bot; for bots only.
///
/// * [chatId]: The chat the message belongs to.
/// * [messageId]: Identifier of the widget message.
/// * [editPublicData]: Pass true to edit public data of the widget.
/// * [publicData]: New public data of the widget; ignored if edit_public_data is false.
/// * [editChatData]: Pass true to edit data of the widget that is specific to the chat.
/// * [chatData]: New data of the widget that is specific to the chat; ignored if edit_chat_data is false.
///
/// [Ok] is returned on completion.
final class EditMessageWidgetData extends TdFunction {
  /// **EditMessageWidgetData** *(editMessageWidgetData)* - TDLib function
  ///
  /// Edits data of a widget sent by the bot; for bots only.
  ///
  /// * [chatId]: The chat the message belongs to.
  /// * [messageId]: Identifier of the widget message.
  /// * [editPublicData]: Pass true to edit public data of the widget.
  /// * [publicData]: New public data of the widget; ignored if edit_public_data is false.
  /// * [editChatData]: Pass true to edit data of the widget that is specific to the chat.
  /// * [chatData]: New data of the widget that is specific to the chat; ignored if edit_chat_data is false.
  ///
  /// [Ok] is returned on completion.
  const EditMessageWidgetData({
    required this.chatId,
    required this.messageId,
    required this.editPublicData,
    required this.publicData,
    required this.editChatData,
    required this.chatData,
  });

  /// The chat the message belongs to
  final int chatId;

  /// Identifier of the widget message
  final int messageId;

  /// Pass true to edit public data of the widget
  final bool editPublicData;

  /// New public data of the widget; ignored if edit_public_data is false
  final String publicData;

  /// Pass true to edit data of the widget that is specific to the chat
  final bool editChatData;

  /// New data of the widget that is specific to the chat; ignored if edit_chat_data is false
  final String chatData;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "message_id": messageId,
      "edit_public_data": editPublicData,
      "public_data": publicData,
      "edit_chat_data": editChatData,
      "chat_data": chatData,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: The chat the message belongs to
  /// * [message_id]: Identifier of the widget message
  /// * [edit_public_data]: Pass true to edit public data of the widget
  /// * [public_data]: New public data of the widget; ignored if edit_public_data is false
  /// * [edit_chat_data]: Pass true to edit data of the widget that is specific to the chat
  /// * [chat_data]: New data of the widget that is specific to the chat; ignored if edit_chat_data is false
  EditMessageWidgetData copyWith({
    int? chatId,
    int? messageId,
    bool? editPublicData,
    String? publicData,
    bool? editChatData,
    String? chatData,
  }) =>
      EditMessageWidgetData(
        chatId: chatId ?? this.chatId,
        messageId: messageId ?? this.messageId,
        editPublicData: editPublicData ?? this.editPublicData,
        publicData: publicData ?? this.publicData,
        editChatData: editChatData ?? this.editChatData,
        chatData: chatData ?? this.chatData,
      );

  /// TDLib object type
  static const String defaultObjectId = 'editMessageWidgetData';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
