part of '../tdapi.dart';

/// **GetNewsfeedSponsoredMessages** *(getNewsfeedSponsoredMessages)* - TDLib function
///
/// Returns sponsored messages to be shown in the newsfeed. If all received sponsored messages were shown, then the method must be called again to receive more. sponsored messages. If no sponsored messages were received, then the method must not be called again until the newsfeed is reopened. If no sponsored message was shown before. the end of the newsfeed, then the first one must be shown after the last message.
///
/// * [forRecommendations]: Pass true to get sponsored messages for the newsfeed returned by getRecommendedNewsfeed; pass false to get them for the newsfeed returned by getNewsfeed.
///
/// [NewsfeedSponsoredMessages] is returned on completion.
final class GetNewsfeedSponsoredMessages extends TdFunction {
  /// **GetNewsfeedSponsoredMessages** *(getNewsfeedSponsoredMessages)* - TDLib function
  ///
  /// Returns sponsored messages to be shown in the newsfeed. If all received sponsored messages were shown, then the method must be called again to receive more. sponsored messages. If no sponsored messages were received, then the method must not be called again until the newsfeed is reopened. If no sponsored message was shown before. the end of the newsfeed, then the first one must be shown after the last message.
  ///
  /// * [forRecommendations]: Pass true to get sponsored messages for the newsfeed returned by getRecommendedNewsfeed; pass false to get them for the newsfeed returned by getNewsfeed.
  ///
  /// [NewsfeedSponsoredMessages] is returned on completion.
  const GetNewsfeedSponsoredMessages({
    required this.forRecommendations,
  });

  /// Pass true to get sponsored messages for the newsfeed returned by getRecommendedNewsfeed; pass false to get them for the newsfeed returned by getNewsfeed
  final bool forRecommendations;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "for_recommendations": forRecommendations,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [for_recommendations]: Pass true to get sponsored messages for the newsfeed returned by getRecommendedNewsfeed; pass false to get them for the newsfeed returned by getNewsfeed
  GetNewsfeedSponsoredMessages copyWith({
    bool? forRecommendations,
  }) =>
      GetNewsfeedSponsoredMessages(
        forRecommendations: forRecommendations ?? this.forRecommendations,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getNewsfeedSponsoredMessages';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
