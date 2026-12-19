part of '../tdapi.dart';

/// **SearchRecommendedNewsfeed** *(searchRecommendedNewsfeed)* - TDLib function
///
/// Returns recommended messages from channels for the newsfeed that are relevant to a query. Can be used only if getOption("is_newsfeed_available").. If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users.
///
/// * [query]: Query to search for; must be non-empty.
/// * [limit]: The maximum number of messages to be returned; 1-200.
///
/// [NewsfeedRecommendations] is returned on completion.
final class SearchRecommendedNewsfeed extends TdFunction {
  /// **SearchRecommendedNewsfeed** *(searchRecommendedNewsfeed)* - TDLib function
  ///
  /// Returns recommended messages from channels for the newsfeed that are relevant to a query. Can be used only if getOption("is_newsfeed_available").. If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users.
  ///
  /// * [query]: Query to search for; must be non-empty.
  /// * [limit]: The maximum number of messages to be returned; 1-200.
  ///
  /// [NewsfeedRecommendations] is returned on completion.
  const SearchRecommendedNewsfeed({
    required this.query,
    required this.limit,
  });

  /// Query to search for; must be non-empty
  final String query;

  /// The maximum number of messages to be returned; 1-200
  final int limit;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "query": query,
      "limit": limit,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [query]: Query to search for; must be non-empty
  /// * [limit]: The maximum number of messages to be returned; 1-200
  SearchRecommendedNewsfeed copyWith({
    String? query,
    int? limit,
  }) =>
      SearchRecommendedNewsfeed(
        query: query ?? this.query,
        limit: limit ?? this.limit,
      );

  /// TDLib object type
  static const String defaultObjectId = 'searchRecommendedNewsfeed';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
