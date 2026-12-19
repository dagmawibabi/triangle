part of '../tdapi.dart';

/// **MarkChatAsNotSpam** *(markChatAsNotSpam)* - TDLib function
///
/// Removes the spam mark from a chat that was automatically marked as spam. The chat is moved to the main chat list and its notification settings are reset to the default.
///
/// * [chatId]: Chat identifier.
///
/// [Ok] is returned on completion.
final class MarkChatAsNotSpam extends TdFunction {
  /// **MarkChatAsNotSpam** *(markChatAsNotSpam)* - TDLib function
  ///
  /// Removes the spam mark from a chat that was automatically marked as spam. The chat is moved to the main chat list and its notification settings are reset to the default.
  ///
  /// * [chatId]: Chat identifier.
  ///
  /// [Ok] is returned on completion.
  const MarkChatAsNotSpam({
    required this.chatId,
  });

  /// Chat identifier
  final int chatId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Chat identifier
  MarkChatAsNotSpam copyWith({
    int? chatId,
  }) =>
      MarkChatAsNotSpam(
        chatId: chatId ?? this.chatId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'markChatAsNotSpam';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
