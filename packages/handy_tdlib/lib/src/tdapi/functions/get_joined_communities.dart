part of '../tdapi.dart';

/// **GetJoinedCommunities** *(getJoinedCommunities)* - TDLib function
///
/// Returns the list of communities joined by the current user.
///
/// [Communities] is returned on completion.
final class GetJoinedCommunities extends TdFunction {
  /// **GetJoinedCommunities** *(getJoinedCommunities)* - TDLib function
  ///
  /// Returns the list of communities joined by the current user.
  ///
  /// [Communities] is returned on completion.
  const GetJoinedCommunities();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "@extra": extra,
    };
  }

  /// Copy instance with no modifications.
  GetJoinedCommunities copyWith() => const GetJoinedCommunities();

  /// TDLib object type
  static const String defaultObjectId = 'getJoinedCommunities';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
