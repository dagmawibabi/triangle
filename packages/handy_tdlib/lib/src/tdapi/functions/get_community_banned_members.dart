part of '../tdapi.dart';

/// **GetCommunityBannedMembers** *(getCommunityBannedMembers)* - TDLib function
///
/// Returns members banned in a community; requires can_ban_members administrator right in the community.
///
/// * [communityId]: Identifier of the community.
/// * [query]: Query to search for.
/// * [offset]: Number of members to skip.
/// * [limit]: The maximum number of members to be returned; up to 200.
///
/// [CommunityBannedMembers] is returned on completion.
final class GetCommunityBannedMembers extends TdFunction {
  /// **GetCommunityBannedMembers** *(getCommunityBannedMembers)* - TDLib function
  ///
  /// Returns members banned in a community; requires can_ban_members administrator right in the community.
  ///
  /// * [communityId]: Identifier of the community.
  /// * [query]: Query to search for.
  /// * [offset]: Number of members to skip.
  /// * [limit]: The maximum number of members to be returned; up to 200.
  ///
  /// [CommunityBannedMembers] is returned on completion.
  const GetCommunityBannedMembers({
    required this.communityId,
    required this.query,
    required this.offset,
    required this.limit,
  });

  /// Identifier of the community
  final int communityId;

  /// Query to search for
  final String query;

  /// Number of members to skip
  final int offset;

  /// The maximum number of members to be returned; up to 200
  final int limit;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "query": query,
      "offset": offset,
      "limit": limit,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [query]: Query to search for
  /// * [offset]: Number of members to skip
  /// * [limit]: The maximum number of members to be returned; up to 200
  GetCommunityBannedMembers copyWith({
    int? communityId,
    String? query,
    int? offset,
    int? limit,
  }) =>
      GetCommunityBannedMembers(
        communityId: communityId ?? this.communityId,
        query: query ?? this.query,
        offset: offset ?? this.offset,
        limit: limit ?? this.limit,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getCommunityBannedMembers';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
