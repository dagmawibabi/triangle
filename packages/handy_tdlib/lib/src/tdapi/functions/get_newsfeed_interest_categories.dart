part of '../tdapi.dart';

/// **GetNewsfeedInterestCategories** *(getNewsfeedInterestCategories)* - TDLib function
///
/// Returns the list of interest categories, which are used to recommend messages for the newsfeed, and the categories chosen by the current user.
///
/// [NewsfeedInterestCategories] is returned on completion.
final class GetNewsfeedInterestCategories extends TdFunction {
  /// **GetNewsfeedInterestCategories** *(getNewsfeedInterestCategories)* - TDLib function
  ///
  /// Returns the list of interest categories, which are used to recommend messages for the newsfeed, and the categories chosen by the current user.
  ///
  /// [NewsfeedInterestCategories] is returned on completion.
  const GetNewsfeedInterestCategories();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "@extra": extra,
    };
  }

  /// Copy instance with no modifications.
  GetNewsfeedInterestCategories copyWith() =>
      const GetNewsfeedInterestCategories();

  /// TDLib object type
  static const String defaultObjectId = 'getNewsfeedInterestCategories';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
