part of '../tdapi.dart';

/// **RemoveCommunityChat** *(removeCommunityChat)* - TDLib function
///
/// Removes a chat from a community. Members of the chat who aren't members of other chats in the community will be removed from the community.. Requires owner privileges in the supergroup or channel chat, or ownership of the bot for chats with bots, or can_edit_chat_list administrator right in the community.
///
/// * [communityId]: Identifier of the community.
/// * [chatId]: Identifier of the chat to remove.
///
/// [Ok] is returned on completion.
final class RemoveCommunityChat extends TdFunction {
  /// **RemoveCommunityChat** *(removeCommunityChat)* - TDLib function
  ///
  /// Removes a chat from a community. Members of the chat who aren't members of other chats in the community will be removed from the community.. Requires owner privileges in the supergroup or channel chat, or ownership of the bot for chats with bots, or can_edit_chat_list administrator right in the community.
  ///
  /// * [communityId]: Identifier of the community.
  /// * [chatId]: Identifier of the chat to remove.
  ///
  /// [Ok] is returned on completion.
  const RemoveCommunityChat({
    required this.communityId,
    required this.chatId,
  });

  /// Identifier of the community
  final int communityId;

  /// Identifier of the chat to remove
  final int chatId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "chat_id": chatId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [chat_id]: Identifier of the chat to remove
  RemoveCommunityChat copyWith({
    int? communityId,
    int? chatId,
  }) =>
      RemoveCommunityChat(
        communityId: communityId ?? this.communityId,
        chatId: chatId ?? this.chatId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'removeCommunityChat';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
