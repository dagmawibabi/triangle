part of '../tdapi.dart';

/// **NewsfeedRecommendation** *(newsfeedRecommendation)* - basic class
///
/// Describes a message recommendation from the newsfeed.
///
/// * [recommendationId]: Identifier of the list of recommendations.
/// * [rank]: Rank of the recommended message in the list of recommendations.
final class NewsfeedRecommendation extends TdObject {
  /// **NewsfeedRecommendation** *(newsfeedRecommendation)* - basic class
  ///
  /// Describes a message recommendation from the newsfeed.
  ///
  /// * [recommendationId]: Identifier of the list of recommendations.
  /// * [rank]: Rank of the recommended message in the list of recommendations.
  const NewsfeedRecommendation({
    required this.recommendationId,
    required this.rank,
  });

  /// Identifier of the list of recommendations
  final int recommendationId;

  /// Rank of the recommended message in the list of recommendations
  final int rank;

  /// Parse from a json
  factory NewsfeedRecommendation.fromJson(Map<String, dynamic> json) =>
      NewsfeedRecommendation(
        recommendationId: json['recommendation_id'] is int
            ? json['recommendation_id']
            : int.parse(json['recommendation_id']),
        rank: json['rank'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "recommendation_id": recommendationId,
      "rank": rank,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [recommendation_id]: Identifier of the list of recommendations
  /// * [rank]: Rank of the recommended message in the list of recommendations
  NewsfeedRecommendation copyWith({
    int? recommendationId,
    int? rank,
  }) =>
      NewsfeedRecommendation(
        recommendationId: recommendationId ?? this.recommendationId,
        rank: rank ?? this.rank,
      );

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedRecommendation';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
