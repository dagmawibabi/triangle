part of '../tdapi.dart';

/// **NewsfeedRecommendations** *(newsfeedRecommendations)* - basic class
///
/// Contains a list of recommended messages from the newsfeed.
///
/// * [recommendationId]: Unique identifier of the list of recommendations.
/// * [items]: The list of recommended items.
final class NewsfeedRecommendations extends TdObject {
  /// **NewsfeedRecommendations** *(newsfeedRecommendations)* - basic class
  ///
  /// Contains a list of recommended messages from the newsfeed.
  ///
  /// * [recommendationId]: Unique identifier of the list of recommendations.
  /// * [items]: The list of recommended items.
  const NewsfeedRecommendations({
    required this.recommendationId,
    required this.items,
    this.extra,
    this.clientId,
  });

  /// Unique identifier of the list of recommendations
  final int recommendationId;

  /// The list of recommended items
  final List<NewsfeedItem> items;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory NewsfeedRecommendations.fromJson(Map<String, dynamic> json) =>
      NewsfeedRecommendations(
        recommendationId: json['recommendation_id'] is int
            ? json['recommendation_id']
            : int.parse(json['recommendation_id']),
        items: List<NewsfeedItem>.from((json['items'] ?? [])
            .map((item) => NewsfeedItem.fromJson(item))
            .toList()),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "recommendation_id": recommendationId,
      "items": items.map((i) => i.toJson()).toList(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [recommendation_id]: Unique identifier of the list of recommendations
  /// * [items]: The list of recommended items
  NewsfeedRecommendations copyWith({
    int? recommendationId,
    List<NewsfeedItem>? items,
    dynamic extra,
    int? clientId,
  }) =>
      NewsfeedRecommendations(
        recommendationId: recommendationId ?? this.recommendationId,
        items: items ?? this.items,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedRecommendations';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
