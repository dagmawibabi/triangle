part of '../tdapi.dart';

/// **SendMessageViewMetrics** *(sendMessageViewMetrics)* - TDLib function
///
/// Informs TDLib about details of a message view by the user from a chat, a message thread, or a forum topic history. The method must be called if. the message wasn't seen for more than 300 milliseconds, the viewport was destroyed, or the total view duration exceeded 5 minutes.
///
/// * [chatId]: Chat identifier.
/// * [messageId]: The identifier of the message being viewed.
/// * [timeInViewMs]: The amount of time the message was seen by at least 1 pixel, in milliseconds.
/// * [activeTimeInViewMs]: The amount of time the message was seen by at least 1 pixel within 15 seconds after any action from the user, in milliseconds.
/// * [heightToViewportRatioPerMille]: The ratio of the full message height to the viewport height in 1/1000 fractions, even for message previews;. 0 if the full message height is unknown.
/// * [seenRangeRatioPerMille]: The ratio of the viewed message height to the full message height in 1/1000 fractions; 0-1000; 0 if the full message height is unknown.
/// * [source]: Source of the message view; pass null if unknown *(optional)*.
/// * [recommendation]: The newsfeed recommendation that led to the message view; pass null if the view isn't related to a recommendation *(optional)*.
///
/// [Ok] is returned on completion.
final class SendMessageViewMetrics extends TdFunction {
  /// **SendMessageViewMetrics** *(sendMessageViewMetrics)* - TDLib function
  ///
  /// Informs TDLib about details of a message view by the user from a chat, a message thread, or a forum topic history. The method must be called if. the message wasn't seen for more than 300 milliseconds, the viewport was destroyed, or the total view duration exceeded 5 minutes.
  ///
  /// * [chatId]: Chat identifier.
  /// * [messageId]: The identifier of the message being viewed.
  /// * [timeInViewMs]: The amount of time the message was seen by at least 1 pixel, in milliseconds.
  /// * [activeTimeInViewMs]: The amount of time the message was seen by at least 1 pixel within 15 seconds after any action from the user, in milliseconds.
  /// * [heightToViewportRatioPerMille]: The ratio of the full message height to the viewport height in 1/1000 fractions, even for message previews;. 0 if the full message height is unknown.
  /// * [seenRangeRatioPerMille]: The ratio of the viewed message height to the full message height in 1/1000 fractions; 0-1000; 0 if the full message height is unknown.
  /// * [source]: Source of the message view; pass null if unknown *(optional)*.
  /// * [recommendation]: The newsfeed recommendation that led to the message view; pass null if the view isn't related to a recommendation *(optional)*.
  ///
  /// [Ok] is returned on completion.
  const SendMessageViewMetrics({
    required this.chatId,
    required this.messageId,
    required this.timeInViewMs,
    required this.activeTimeInViewMs,
    required this.heightToViewportRatioPerMille,
    required this.seenRangeRatioPerMille,
    this.source,
    this.recommendation,
  });

  /// Chat identifier
  final int chatId;

  /// The identifier of the message being viewed
  final int messageId;

  /// The amount of time the message was seen by at least 1 pixel, in milliseconds
  final int timeInViewMs;

  /// The amount of time the message was seen by at least 1 pixel within 15 seconds after any action from the user, in milliseconds
  final int activeTimeInViewMs;

  /// The ratio of the full message height to the viewport height in 1/1000 fractions, even for message previews;. 0 if the full message height is unknown
  final int heightToViewportRatioPerMille;

  /// The ratio of the viewed message height to the full message height in 1/1000 fractions; 0-1000; 0 if the full message height is unknown
  final int seenRangeRatioPerMille;

  /// Source of the message view; pass null if unknown
  final MessageSource? source;

  /// The newsfeed recommendation that led to the message view; pass null if the view isn't related to a recommendation
  final NewsfeedRecommendation? recommendation;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "message_id": messageId,
      "time_in_view_ms": timeInViewMs,
      "active_time_in_view_ms": activeTimeInViewMs,
      "height_to_viewport_ratio_per_mille": heightToViewportRatioPerMille,
      "seen_range_ratio_per_mille": seenRangeRatioPerMille,
      "source": source?.toJson(),
      "recommendation": recommendation?.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Chat identifier
  /// * [message_id]: The identifier of the message being viewed
  /// * [time_in_view_ms]: The amount of time the message was seen by at least 1 pixel, in milliseconds
  /// * [active_time_in_view_ms]: The amount of time the message was seen by at least 1 pixel within 15 seconds after any action from the user, in milliseconds
  /// * [height_to_viewport_ratio_per_mille]: The ratio of the full message height to the viewport height in 1/1000 fractions, even for message previews;. 0 if the full message height is unknown
  /// * [seen_range_ratio_per_mille]: The ratio of the viewed message height to the full message height in 1/1000 fractions; 0-1000; 0 if the full message height is unknown
  /// * [source]: Source of the message view; pass null if unknown
  /// * [recommendation]: The newsfeed recommendation that led to the message view; pass null if the view isn't related to a recommendation
  SendMessageViewMetrics copyWith({
    int? chatId,
    int? messageId,
    int? timeInViewMs,
    int? activeTimeInViewMs,
    int? heightToViewportRatioPerMille,
    int? seenRangeRatioPerMille,
    MessageSource? source,
    NewsfeedRecommendation? recommendation,
  }) =>
      SendMessageViewMetrics(
        chatId: chatId ?? this.chatId,
        messageId: messageId ?? this.messageId,
        timeInViewMs: timeInViewMs ?? this.timeInViewMs,
        activeTimeInViewMs: activeTimeInViewMs ?? this.activeTimeInViewMs,
        heightToViewportRatioPerMille:
            heightToViewportRatioPerMille ?? this.heightToViewportRatioPerMille,
        seenRangeRatioPerMille:
            seenRangeRatioPerMille ?? this.seenRangeRatioPerMille,
        source: source ?? this.source,
        recommendation: recommendation ?? this.recommendation,
      );

  /// TDLib object type
  static const String defaultObjectId = 'sendMessageViewMetrics';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
