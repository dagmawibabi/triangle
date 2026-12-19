part of '../tdapi.dart';

/// **CommunityBannedMembers** *(communityBannedMembers)* - basic class
///
/// Represents a list of members banned in a community.
///
/// * [totalCount]: Approximate total number of banned members found.
/// * [members]: List of the banned members.
final class CommunityBannedMembers extends TdObject {
  /// **CommunityBannedMembers** *(communityBannedMembers)* - basic class
  ///
  /// Represents a list of members banned in a community.
  ///
  /// * [totalCount]: Approximate total number of banned members found.
  /// * [members]: List of the banned members.
  const CommunityBannedMembers({
    required this.totalCount,
    required this.members,
    this.extra,
    this.clientId,
  });

  /// Approximate total number of banned members found
  final int totalCount;

  /// List of the banned members
  final List<CommunityBannedMember> members;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory CommunityBannedMembers.fromJson(Map<String, dynamic> json) =>
      CommunityBannedMembers(
        totalCount: json['total_count'],
        members: List<CommunityBannedMember>.from((json['members'] ?? [])
            .map((item) => CommunityBannedMember.fromJson(item))
            .toList()),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "total_count": totalCount,
      "members": members.map((i) => i.toJson()).toList(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [total_count]: Approximate total number of banned members found
  /// * [members]: List of the banned members
  CommunityBannedMembers copyWith({
    int? totalCount,
    List<CommunityBannedMember>? members,
    dynamic extra,
    int? clientId,
  }) =>
      CommunityBannedMembers(
        totalCount: totalCount ?? this.totalCount,
        members: members ?? this.members,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'communityBannedMembers';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
