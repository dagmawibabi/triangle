part of '../tdapi.dart';

/// **EditBotProfileWidgetChatData** *(editBotProfileWidgetChatData)* - TDLib function
///
/// Edits data of the profile widget of the bot that is specific to a user; for bots only.
///
/// * [userId]: Identifier of the user.
/// * [chatData]: New data of the widget that is specific to the user.
///
/// [Ok] is returned on completion.
final class EditBotProfileWidgetChatData extends TdFunction {
  /// **EditBotProfileWidgetChatData** *(editBotProfileWidgetChatData)* - TDLib function
  ///
  /// Edits data of the profile widget of the bot that is specific to a user; for bots only.
  ///
  /// * [userId]: Identifier of the user.
  /// * [chatData]: New data of the widget that is specific to the user.
  ///
  /// [Ok] is returned on completion.
  const EditBotProfileWidgetChatData({
    required this.userId,
    required this.chatData,
  });

  /// Identifier of the user
  final int userId;

  /// New data of the widget that is specific to the user
  final String chatData;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "user_id": userId,
      "chat_data": chatData,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [user_id]: Identifier of the user
  /// * [chat_data]: New data of the widget that is specific to the user
  EditBotProfileWidgetChatData copyWith({
    int? userId,
    String? chatData,
  }) =>
      EditBotProfileWidgetChatData(
        userId: userId ?? this.userId,
        chatData: chatData ?? this.chatData,
      );

  /// TDLib object type
  static const String defaultObjectId = 'editBotProfileWidgetChatData';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
