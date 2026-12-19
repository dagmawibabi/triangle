part of '../tdapi.dart';

/// **AddCommunityChat** *(addCommunityChat)* - TDLib function
///
/// Adds a chat to a community. If the current user isn't allowed to change the list of chats in the community, then a request to add the chat. is sent to administrators of the community instead and the method fails with the error "COMMUNITY_REQUEST_CREATED".
///
/// * [communityId]: Identifier of the community.
/// * [chatId]: Identifier of the chat to add; only chats with owned bots and owned basic group, supergroup, and channel chats are allowed;. basic group chats will be automatically upgraded to supergroup chats. A community can have up to getOption("community_chat_count_max") supergroup and channel chats. and up to getOption("community_bot_count_max") chats with bots; otherwise, the method fails with the error "COMMUNITY_PEERS_TOO_MUCH".
/// * [isHidden]: Pass true if the chat will be visible only to administrators of the community.
///
/// [Ok] is returned on completion.
final class AddCommunityChat extends TdFunction {
  /// **AddCommunityChat** *(addCommunityChat)* - TDLib function
  ///
  /// Adds a chat to a community. If the current user isn't allowed to change the list of chats in the community, then a request to add the chat. is sent to administrators of the community instead and the method fails with the error "COMMUNITY_REQUEST_CREATED".
  ///
  /// * [communityId]: Identifier of the community.
  /// * [chatId]: Identifier of the chat to add; only chats with owned bots and owned basic group, supergroup, and channel chats are allowed;. basic group chats will be automatically upgraded to supergroup chats. A community can have up to getOption("community_chat_count_max") supergroup and channel chats. and up to getOption("community_bot_count_max") chats with bots; otherwise, the method fails with the error "COMMUNITY_PEERS_TOO_MUCH".
  /// * [isHidden]: Pass true if the chat will be visible only to administrators of the community.
  ///
  /// [Ok] is returned on completion.
  const AddCommunityChat({
    required this.communityId,
    required this.chatId,
    required this.isHidden,
  });

  /// Identifier of the community
  final int communityId;

  /// Identifier of the chat to add; only chats with owned bots and owned basic group, supergroup, and channel chats are allowed;. basic group chats will be automatically upgraded to supergroup chats. A community can have up to getOption("community_chat_count_max") supergroup and channel chats. and up to getOption("community_bot_count_max") chats with bots; otherwise, the method fails with the error "COMMUNITY_PEERS_TOO_MUCH"
  final int chatId;

  /// Pass true if the chat will be visible only to administrators of the community
  final bool isHidden;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "chat_id": chatId,
      "is_hidden": isHidden,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [chat_id]: Identifier of the chat to add; only chats with owned bots and owned basic group, supergroup, and channel chats are allowed;. basic group chats will be automatically upgraded to supergroup chats. A community can have up to getOption("community_chat_count_max") supergroup and channel chats. and up to getOption("community_bot_count_max") chats with bots; otherwise, the method fails with the error "COMMUNITY_PEERS_TOO_MUCH"
  /// * [is_hidden]: Pass true if the chat will be visible only to administrators of the community
  AddCommunityChat copyWith({
    int? communityId,
    int? chatId,
    bool? isHidden,
  }) =>
      AddCommunityChat(
        communityId: communityId ?? this.communityId,
        chatId: chatId ?? this.chatId,
        isHidden: isHidden ?? this.isHidden,
      );

  /// TDLib object type
  static const String defaultObjectId = 'addCommunityChat';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
