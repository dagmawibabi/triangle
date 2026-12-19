part of '../tdapi.dart';

/// **CommunityMemberChats** *(communityMemberChats)* - basic class
///
/// Contains information about chats in a community that are joined or owned by a member of the community.
///
/// * [ownedChatIds]: Identifiers of the chats owned by the member. The chats will be removed from the community if the member is banned in the community.
/// * [joinedChatIds]: Identifiers of the non-owned chats joined by the member.
final class CommunityMemberChats extends TdObject {
  /// **CommunityMemberChats** *(communityMemberChats)* - basic class
  ///
  /// Contains information about chats in a community that are joined or owned by a member of the community.
  ///
  /// * [ownedChatIds]: Identifiers of the chats owned by the member. The chats will be removed from the community if the member is banned in the community.
  /// * [joinedChatIds]: Identifiers of the non-owned chats joined by the member.
  const CommunityMemberChats({
    required this.ownedChatIds,
    required this.joinedChatIds,
    this.extra,
    this.clientId,
  });

  /// Identifiers of the chats owned by the member. The chats will be removed from the community if the member is banned in the community
  final List<int> ownedChatIds;

  /// Identifiers of the non-owned chats joined by the member
  final List<int> joinedChatIds;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory CommunityMemberChats.fromJson(Map<String, dynamic> json) =>
      CommunityMemberChats(
        ownedChatIds: List<int>.from(
            (json['owned_chat_ids'] ?? []).map((item) => item).toList()),
        joinedChatIds: List<int>.from(
            (json['joined_chat_ids'] ?? []).map((item) => item).toList()),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "owned_chat_ids": ownedChatIds.map((i) => i).toList(),
      "joined_chat_ids": joinedChatIds.map((i) => i).toList(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [owned_chat_ids]: Identifiers of the chats owned by the member. The chats will be removed from the community if the member is banned in the community
  /// * [joined_chat_ids]: Identifiers of the non-owned chats joined by the member
  CommunityMemberChats copyWith({
    List<int>? ownedChatIds,
    List<int>? joinedChatIds,
    dynamic extra,
    int? clientId,
  }) =>
      CommunityMemberChats(
        ownedChatIds: ownedChatIds ?? this.ownedChatIds,
        joinedChatIds: joinedChatIds ?? this.joinedChatIds,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'communityMemberChats';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
