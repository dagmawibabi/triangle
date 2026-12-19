part of '../tdapi.dart';

/// **CommunityAdministrator** *(communityAdministrator)* - basic class
///
/// Describes an administrator of a community.
///
/// * [userId]: Identifier of the user.
/// * [status]: Status of the user in the community; communityMemberStatusCreator or communityMemberStatusAdministrator.
final class CommunityAdministrator extends TdObject {
  /// **CommunityAdministrator** *(communityAdministrator)* - basic class
  ///
  /// Describes an administrator of a community.
  ///
  /// * [userId]: Identifier of the user.
  /// * [status]: Status of the user in the community; communityMemberStatusCreator or communityMemberStatusAdministrator.
  const CommunityAdministrator({
    required this.userId,
    required this.status,
  });

  /// Identifier of the user
  final int userId;

  /// Status of the user in the community; communityMemberStatusCreator or communityMemberStatusAdministrator
  final CommunityMemberStatus status;

  /// Parse from a json
  factory CommunityAdministrator.fromJson(Map<String, dynamic> json) =>
      CommunityAdministrator(
        userId: json['user_id'],
        status: CommunityMemberStatus.fromJson(json['status']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "user_id": userId,
      "status": status.toJson(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [user_id]: Identifier of the user
  /// * [status]: Status of the user in the community; communityMemberStatusCreator or communityMemberStatusAdministrator
  CommunityAdministrator copyWith({
    int? userId,
    CommunityMemberStatus? status,
  }) =>
      CommunityAdministrator(
        userId: userId ?? this.userId,
        status: status ?? this.status,
      );

  /// TDLib object type
  static const String defaultObjectId = 'communityAdministrator';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
