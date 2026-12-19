part of '../tdapi.dart';

/// **GetRecommendedNewsfeed** *(getRecommendedNewsfeed)* - TDLib function
///
/// Returns recommended messages from channels for the newsfeed. Can be used only if getOption("is_newsfeed_available").. If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users.
///
/// * [limit]: The maximum number of messages to be returned; 1-200.
/// * [refresh]: Pass true if the user explicitly requested to refresh the recommendations.
///
/// [NewsfeedRecommendations] is returned on completion.
final class GetRecommendedNewsfeed extends TdFunction {
  /// **GetRecommendedNewsfeed** *(getRecommendedNewsfeed)* - TDLib function
  ///
  /// Returns recommended messages from channels for the newsfeed. Can be used only if getOption("is_newsfeed_available").. If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users.
  ///
  /// * [limit]: The maximum number of messages to be returned; 1-200.
  /// * [refresh]: Pass true if the user explicitly requested to refresh the recommendations.
  ///
  /// [NewsfeedRecommendations] is returned on completion.
  const GetRecommendedNewsfeed({
    required this.limit,
    required this.refresh,
  });

  /// The maximum number of messages to be returned; 1-200
  final int limit;

  /// Pass true if the user explicitly requested to refresh the recommendations
  final bool refresh;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "limit": limit,
      "refresh": refresh,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [limit]: The maximum number of messages to be returned; 1-200
  /// * [refresh]: Pass true if the user explicitly requested to refresh the recommendations
  GetRecommendedNewsfeed copyWith({
    int? limit,
    bool? refresh,
  }) =>
      GetRecommendedNewsfeed(
        limit: limit ?? this.limit,
        refresh: refresh ?? this.refresh,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getRecommendedNewsfeed';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
