part of '../tdapi.dart';

/// **GetForumTopicPopularIcons** *(getForumTopicPopularIcons)* - TDLib function
///
/// Returns the list of custom emoji that are most often used as icons of recent topics in a forum supergroup chat.
///
/// * [chatId]: Identifier of the chat.
///
/// [Stickers] is returned on completion.
final class GetForumTopicPopularIcons extends TdFunction {
  /// **GetForumTopicPopularIcons** *(getForumTopicPopularIcons)* - TDLib function
  ///
  /// Returns the list of custom emoji that are most often used as icons of recent topics in a forum supergroup chat.
  ///
  /// * [chatId]: Identifier of the chat.
  ///
  /// [Stickers] is returned on completion.
  const GetForumTopicPopularIcons({
    required this.chatId,
  });

  /// Identifier of the chat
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
  /// * [chat_id]: Identifier of the chat
  GetForumTopicPopularIcons copyWith({
    int? chatId,
  }) =>
      GetForumTopicPopularIcons(
        chatId: chatId ?? this.chatId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getForumTopicPopularIcons';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
