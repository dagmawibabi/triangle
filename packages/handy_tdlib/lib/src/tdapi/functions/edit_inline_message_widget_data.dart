part of '../tdapi.dart';

/// **EditInlineMessageWidgetData** *(editInlineMessageWidgetData)* - TDLib function
///
/// Edits data of a widget in an inline message sent via the bot; for bots only.
///
/// * [inlineMessageId]: Inline message identifier.
/// * [editPublicData]: Pass true to edit public data of the widget.
/// * [publicData]: New public data of the widget; ignored if edit_public_data is false.
/// * [editChatData]: Pass true to edit data of the widget that is specific to the chat.
/// * [chatData]: New data of the widget that is specific to the chat; ignored if edit_chat_data is false.
///
/// [Ok] is returned on completion.
final class EditInlineMessageWidgetData extends TdFunction {
  /// **EditInlineMessageWidgetData** *(editInlineMessageWidgetData)* - TDLib function
  ///
  /// Edits data of a widget in an inline message sent via the bot; for bots only.
  ///
  /// * [inlineMessageId]: Inline message identifier.
  /// * [editPublicData]: Pass true to edit public data of the widget.
  /// * [publicData]: New public data of the widget; ignored if edit_public_data is false.
  /// * [editChatData]: Pass true to edit data of the widget that is specific to the chat.
  /// * [chatData]: New data of the widget that is specific to the chat; ignored if edit_chat_data is false.
  ///
  /// [Ok] is returned on completion.
  const EditInlineMessageWidgetData({
    required this.inlineMessageId,
    required this.editPublicData,
    required this.publicData,
    required this.editChatData,
    required this.chatData,
  });

  /// Inline message identifier
  final String inlineMessageId;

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
      "inline_message_id": inlineMessageId,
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
  /// * [inline_message_id]: Inline message identifier
  /// * [edit_public_data]: Pass true to edit public data of the widget
  /// * [public_data]: New public data of the widget; ignored if edit_public_data is false
  /// * [edit_chat_data]: Pass true to edit data of the widget that is specific to the chat
  /// * [chat_data]: New data of the widget that is specific to the chat; ignored if edit_chat_data is false
  EditInlineMessageWidgetData copyWith({
    String? inlineMessageId,
    bool? editPublicData,
    String? publicData,
    bool? editChatData,
    String? chatData,
  }) =>
      EditInlineMessageWidgetData(
        inlineMessageId: inlineMessageId ?? this.inlineMessageId,
        editPublicData: editPublicData ?? this.editPublicData,
        publicData: publicData ?? this.publicData,
        editChatData: editChatData ?? this.editChatData,
        chatData: chatData ?? this.chatData,
      );

  /// TDLib object type
  static const String defaultObjectId = 'editInlineMessageWidgetData';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
