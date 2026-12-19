part of '../tdapi.dart';

/// **ToggleCommunityMemberIsBanned** *(toggleCommunityMemberIsBanned)* - TDLib function
///
/// Bans or unbans a member of a community; requires can_ban_members administrator right in the community. A banned member is banned in all chats of the community.. Administrators of the community can be banned only by the owner of the community and administrators who can edit administrator rights of the member.. If an owner of a chat in the community is banned, then the chat is removed from the community; in this case, can_edit_chat_list administrator right is also required.
///
/// * [communityId]: Identifier of the community.
/// * [memberId]: Identifier of the member to ban or unban.
/// * [isBanned]: Pass true to ban the member; pass false to unban the member.
///
/// [Ok] is returned on completion.
final class ToggleCommunityMemberIsBanned extends TdFunction {
  /// **ToggleCommunityMemberIsBanned** *(toggleCommunityMemberIsBanned)* - TDLib function
  ///
  /// Bans or unbans a member of a community; requires can_ban_members administrator right in the community. A banned member is banned in all chats of the community.. Administrators of the community can be banned only by the owner of the community and administrators who can edit administrator rights of the member.. If an owner of a chat in the community is banned, then the chat is removed from the community; in this case, can_edit_chat_list administrator right is also required.
  ///
  /// * [communityId]: Identifier of the community.
  /// * [memberId]: Identifier of the member to ban or unban.
  /// * [isBanned]: Pass true to ban the member; pass false to unban the member.
  ///
  /// [Ok] is returned on completion.
  const ToggleCommunityMemberIsBanned({
    required this.communityId,
    required this.memberId,
    required this.isBanned,
  });

  /// Identifier of the community
  final int communityId;

  /// Identifier of the member to ban or unban
  final MessageSender memberId;

  /// Pass true to ban the member; pass false to unban the member
  final bool isBanned;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "member_id": memberId.toJson(),
      "is_banned": isBanned,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [member_id]: Identifier of the member to ban or unban
  /// * [is_banned]: Pass true to ban the member; pass false to unban the member
  ToggleCommunityMemberIsBanned copyWith({
    int? communityId,
    MessageSender? memberId,
    bool? isBanned,
  }) =>
      ToggleCommunityMemberIsBanned(
        communityId: communityId ?? this.communityId,
        memberId: memberId ?? this.memberId,
        isBanned: isBanned ?? this.isBanned,
      );

  /// TDLib object type
  static const String defaultObjectId = 'toggleCommunityMemberIsBanned';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
