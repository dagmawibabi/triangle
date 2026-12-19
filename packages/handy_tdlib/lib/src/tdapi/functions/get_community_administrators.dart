part of '../tdapi.dart';

/// **GetCommunityAdministrators** *(getCommunityAdministrators)* - TDLib function
///
/// Returns the list of administrators of a community; requires administrator privileges in the community.
///
/// * [communityId]: Identifier of the community.
///
/// [CommunityAdministrators] is returned on completion.
final class GetCommunityAdministrators extends TdFunction {
  /// **GetCommunityAdministrators** *(getCommunityAdministrators)* - TDLib function
  ///
  /// Returns the list of administrators of a community; requires administrator privileges in the community.
  ///
  /// * [communityId]: Identifier of the community.
  ///
  /// [CommunityAdministrators] is returned on completion.
  const GetCommunityAdministrators({
    required this.communityId,
  });

  /// Identifier of the community
  final int communityId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  GetCommunityAdministrators copyWith({
    int? communityId,
  }) =>
      GetCommunityAdministrators(
        communityId: communityId ?? this.communityId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getCommunityAdministrators';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
