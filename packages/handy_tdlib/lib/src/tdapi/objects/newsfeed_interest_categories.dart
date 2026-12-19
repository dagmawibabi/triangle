part of '../tdapi.dart';

/// **NewsfeedInterestCategories** *(newsfeedInterestCategories)* - basic class
///
/// Contains a list of interest categories.
///
/// * [categories]: List of available interest categories.
/// * [selectedCategoryIds]: Identifiers of the interest categories chosen by the current user.
final class NewsfeedInterestCategories extends TdObject {
  /// **NewsfeedInterestCategories** *(newsfeedInterestCategories)* - basic class
  ///
  /// Contains a list of interest categories.
  ///
  /// * [categories]: List of available interest categories.
  /// * [selectedCategoryIds]: Identifiers of the interest categories chosen by the current user.
  const NewsfeedInterestCategories({
    required this.categories,
    required this.selectedCategoryIds,
    this.extra,
    this.clientId,
  });

  /// List of available interest categories
  final List<NewsfeedInterestCategory> categories;

  /// Identifiers of the interest categories chosen by the current user
  final List<int> selectedCategoryIds;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory NewsfeedInterestCategories.fromJson(Map<String, dynamic> json) =>
      NewsfeedInterestCategories(
        categories: List<NewsfeedInterestCategory>.from(
            (json['categories'] ?? [])
                .map((item) => NewsfeedInterestCategory.fromJson(item))
                .toList()),
        selectedCategoryIds: List<int>.from(
            (json['selected_category_ids'] ?? []).map((item) => item).toList()),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "categories": categories.map((i) => i.toJson()).toList(),
      "selected_category_ids": selectedCategoryIds.map((i) => i).toList(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [categories]: List of available interest categories
  /// * [selected_category_ids]: Identifiers of the interest categories chosen by the current user
  NewsfeedInterestCategories copyWith({
    List<NewsfeedInterestCategory>? categories,
    List<int>? selectedCategoryIds,
    dynamic extra,
    int? clientId,
  }) =>
      NewsfeedInterestCategories(
        categories: categories ?? this.categories,
        selectedCategoryIds: selectedCategoryIds ?? this.selectedCategoryIds,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedInterestCategories';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
