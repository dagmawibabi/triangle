part of '../tdapi.dart';

/// **SetNewsfeedInterestCategories** *(setNewsfeedInterestCategories)* - TDLib function
///
/// Changes the list of interest categories chosen by the current user, which are used to recommend messages for the newsfeed.
///
/// * [categoryIds]: Identifiers of the chosen interest categories; replaces the previously chosen categories.
///
/// [Ok] is returned on completion.
final class SetNewsfeedInterestCategories extends TdFunction {
  /// **SetNewsfeedInterestCategories** *(setNewsfeedInterestCategories)* - TDLib function
  ///
  /// Changes the list of interest categories chosen by the current user, which are used to recommend messages for the newsfeed.
  ///
  /// * [categoryIds]: Identifiers of the chosen interest categories; replaces the previously chosen categories.
  ///
  /// [Ok] is returned on completion.
  const SetNewsfeedInterestCategories({
    required this.categoryIds,
  });

  /// Identifiers of the chosen interest categories; replaces the previously chosen categories
  final List<int> categoryIds;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "category_ids": categoryIds.map((i) => i).toList(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [category_ids]: Identifiers of the chosen interest categories; replaces the previously chosen categories
  SetNewsfeedInterestCategories copyWith({
    List<int>? categoryIds,
  }) =>
      SetNewsfeedInterestCategories(
        categoryIds: categoryIds ?? this.categoryIds,
      );

  /// TDLib object type
  static const String defaultObjectId = 'setNewsfeedInterestCategories';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
