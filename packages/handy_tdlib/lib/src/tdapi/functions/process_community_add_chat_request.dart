part of '../tdapi.dart';

/// **ProcessCommunityAddChatRequest** *(processCommunityAddChatRequest)* - TDLib function
///
/// Handles a pending request to add a chat to a community; requires can_edit_chat_list administrator right in the community.
///
/// * [communityId]: Identifier of the community.
/// * [chatId]: Identifier of the chat from the request.
/// * [approve]: Pass true to approve the request and add the chat to the community; pass false to decline it.. If the community already has the maximum number of chats, then approval fails with the error "COMMUNITY_PEERS_TOO_MUCH".
///
/// [Ok] is returned on completion.
final class ProcessCommunityAddChatRequest extends TdFunction {
  /// **ProcessCommunityAddChatRequest** *(processCommunityAddChatRequest)* - TDLib function
  ///
  /// Handles a pending request to add a chat to a community; requires can_edit_chat_list administrator right in the community.
  ///
  /// * [communityId]: Identifier of the community.
  /// * [chatId]: Identifier of the chat from the request.
  /// * [approve]: Pass true to approve the request and add the chat to the community; pass false to decline it.. If the community already has the maximum number of chats, then approval fails with the error "COMMUNITY_PEERS_TOO_MUCH".
  ///
  /// [Ok] is returned on completion.
  const ProcessCommunityAddChatRequest({
    required this.communityId,
    required this.chatId,
    required this.approve,
  });

  /// Identifier of the community
  final int communityId;

  /// Identifier of the chat from the request
  final int chatId;

  /// Pass true to approve the request and add the chat to the community; pass false to decline it.. If the community already has the maximum number of chats, then approval fails with the error "COMMUNITY_PEERS_TOO_MUCH"
  final bool approve;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "chat_id": chatId,
      "approve": approve,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [chat_id]: Identifier of the chat from the request
  /// * [approve]: Pass true to approve the request and add the chat to the community; pass false to decline it.. If the community already has the maximum number of chats, then approval fails with the error "COMMUNITY_PEERS_TOO_MUCH"
  ProcessCommunityAddChatRequest copyWith({
    int? communityId,
    int? chatId,
    bool? approve,
  }) =>
      ProcessCommunityAddChatRequest(
        communityId: communityId ?? this.communityId,
        chatId: chatId ?? this.chatId,
        approve: approve ?? this.approve,
      );

  /// TDLib object type
  static const String defaultObjectId = 'processCommunityAddChatRequest';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
