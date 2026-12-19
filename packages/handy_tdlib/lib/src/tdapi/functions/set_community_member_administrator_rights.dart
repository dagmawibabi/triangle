part of '../tdapi.dart';

/// **SetCommunityMemberAdministratorRights** *(setCommunityMemberAdministratorRights)* - TDLib function
///
/// Changes administrator rights of a user in a community; requires can_promote_members administrator right in the community.
///
/// * [communityId]: Identifier of the community.
/// * [userId]: Identifier of the user.
/// * [rights]: New administrator rights of the user; pass null or rights with all fields set to false to demote the user *(optional)*.
///
/// [Ok] is returned on completion.
final class SetCommunityMemberAdministratorRights extends TdFunction {
  /// **SetCommunityMemberAdministratorRights** *(setCommunityMemberAdministratorRights)* - TDLib function
  ///
  /// Changes administrator rights of a user in a community; requires can_promote_members administrator right in the community.
  ///
  /// * [communityId]: Identifier of the community.
  /// * [userId]: Identifier of the user.
  /// * [rights]: New administrator rights of the user; pass null or rights with all fields set to false to demote the user *(optional)*.
  ///
  /// [Ok] is returned on completion.
  const SetCommunityMemberAdministratorRights({
    required this.communityId,
    required this.userId,
    this.rights,
  });

  /// Identifier of the community
  final int communityId;

  /// Identifier of the user
  final int userId;

  /// New administrator rights of the user; pass null or rights with all fields set to false to demote the user
  final CommunityAdministratorRights? rights;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "user_id": userId,
      "rights": rights?.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [user_id]: Identifier of the user
  /// * [rights]: New administrator rights of the user; pass null or rights with all fields set to false to demote the user
  SetCommunityMemberAdministratorRights copyWith({
    int? communityId,
    int? userId,
    CommunityAdministratorRights? rights,
  }) =>
      SetCommunityMemberAdministratorRights(
        communityId: communityId ?? this.communityId,
        userId: userId ?? this.userId,
        rights: rights ?? this.rights,
      );

  /// TDLib object type
  static const String defaultObjectId = 'setCommunityMemberAdministratorRights';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
