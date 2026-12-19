part of '../tdapi.dart';

/// **CommunityBannedMember** *(communityBannedMember)* - basic class
///
/// Describes a member banned in a community.
///
/// * [memberId]: Identifier of the banned member.
/// * [bannedByUserId]: Identifier of the user who banned the member.
/// * [banDate]: Point in time (Unix timestamp) when the member was banned.
final class CommunityBannedMember extends TdObject {
  /// **CommunityBannedMember** *(communityBannedMember)* - basic class
  ///
  /// Describes a member banned in a community.
  ///
  /// * [memberId]: Identifier of the banned member.
  /// * [bannedByUserId]: Identifier of the user who banned the member.
  /// * [banDate]: Point in time (Unix timestamp) when the member was banned.
  const CommunityBannedMember({
    required this.memberId,
    required this.bannedByUserId,
    required this.banDate,
  });

  /// Identifier of the banned member
  final MessageSender memberId;

  /// Identifier of the user who banned the member
  final int bannedByUserId;

  /// Point in time (Unix timestamp) when the member was banned
  final int banDate;

  /// Parse from a json
  factory CommunityBannedMember.fromJson(Map<String, dynamic> json) =>
      CommunityBannedMember(
        memberId: MessageSender.fromJson(json['member_id']),
        bannedByUserId: json['banned_by_user_id'],
        banDate: json['ban_date'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "member_id": memberId.toJson(),
      "banned_by_user_id": bannedByUserId,
      "ban_date": banDate,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [member_id]: Identifier of the banned member
  /// * [banned_by_user_id]: Identifier of the user who banned the member
  /// * [ban_date]: Point in time (Unix timestamp) when the member was banned
  CommunityBannedMember copyWith({
    MessageSender? memberId,
    int? bannedByUserId,
    int? banDate,
  }) =>
      CommunityBannedMember(
        memberId: memberId ?? this.memberId,
        bannedByUserId: bannedByUserId ?? this.bannedByUserId,
        banDate: banDate ?? this.banDate,
      );

  /// TDLib object type
  static const String defaultObjectId = 'communityBannedMember';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
