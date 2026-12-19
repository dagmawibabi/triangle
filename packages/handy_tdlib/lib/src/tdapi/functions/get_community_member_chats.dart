part of '../tdapi.dart';

/// **GetCommunityMemberChats** *(getCommunityMemberChats)* - TDLib function
///
/// Returns chats in a community that were joined by a member of the community; requires can_ban_members administrator right in the community.. Can be used to show chats that will be affected by the member ban.
///
/// * [communityId]: Identifier of the community.
/// * [memberId]: Identifier of the member.
///
/// [CommunityMemberChats] is returned on completion.
final class GetCommunityMemberChats extends TdFunction {
  /// **GetCommunityMemberChats** *(getCommunityMemberChats)* - TDLib function
  ///
  /// Returns chats in a community that were joined by a member of the community; requires can_ban_members administrator right in the community.. Can be used to show chats that will be affected by the member ban.
  ///
  /// * [communityId]: Identifier of the community.
  /// * [memberId]: Identifier of the member.
  ///
  /// [CommunityMemberChats] is returned on completion.
  const GetCommunityMemberChats({
    required this.communityId,
    required this.memberId,
  });

  /// Identifier of the community
  final int communityId;

  /// Identifier of the member
  final MessageSender memberId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "member_id": memberId.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [member_id]: Identifier of the member
  GetCommunityMemberChats copyWith({
    int? communityId,
    MessageSender? memberId,
  }) =>
      GetCommunityMemberChats(
        communityId: communityId ?? this.communityId,
        memberId: memberId ?? this.memberId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getCommunityMemberChats';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
