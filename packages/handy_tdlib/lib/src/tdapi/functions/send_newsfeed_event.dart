part of '../tdapi.dart';

/// **SendNewsfeedEvent** *(sendNewsfeedEvent)* - TDLib function
///
/// Informs TDLib about an action with a message or a chat from the newsfeed that can't be observed by the server.
///
/// * [chatId]: Identifier of the channel chat.
/// * [messageId]: Identifier of the message; pass 0 for newsfeedActionHideChat and newsfeedActionOpenChat if the action isn't related to a message.
/// * [action]: The action.
/// * [durationMs]: Duration of the action, in milliseconds; for example, the time before returning to the app after a link was opened or the duration of media viewing; 0 if unknown.
/// * [source]: Source of the action; pass null if unknown *(optional)*.
/// * [recommendation]: The newsfeed recommendation that led to the action; pass null if the action isn't related to a recommendation *(optional)*.
///
/// [Ok] is returned on completion.
final class SendNewsfeedEvent extends TdFunction {
  /// **SendNewsfeedEvent** *(sendNewsfeedEvent)* - TDLib function
  ///
  /// Informs TDLib about an action with a message or a chat from the newsfeed that can't be observed by the server.
  ///
  /// * [chatId]: Identifier of the channel chat.
  /// * [messageId]: Identifier of the message; pass 0 for newsfeedActionHideChat and newsfeedActionOpenChat if the action isn't related to a message.
  /// * [action]: The action.
  /// * [durationMs]: Duration of the action, in milliseconds; for example, the time before returning to the app after a link was opened or the duration of media viewing; 0 if unknown.
  /// * [source]: Source of the action; pass null if unknown *(optional)*.
  /// * [recommendation]: The newsfeed recommendation that led to the action; pass null if the action isn't related to a recommendation *(optional)*.
  ///
  /// [Ok] is returned on completion.
  const SendNewsfeedEvent({
    required this.chatId,
    required this.messageId,
    required this.action,
    required this.durationMs,
    this.source,
    this.recommendation,
  });

  /// Identifier of the channel chat
  final int chatId;

  /// Identifier of the message; pass 0 for newsfeedActionHideChat and newsfeedActionOpenChat if the action isn't related to a message
  final int messageId;

  /// The action
  final NewsfeedAction action;

  /// Duration of the action, in milliseconds; for example, the time before returning to the app after a link was opened or the duration of media viewing; 0 if unknown
  final int durationMs;

  /// Source of the action; pass null if unknown
  final MessageSource? source;

  /// The newsfeed recommendation that led to the action; pass null if the action isn't related to a recommendation
  final NewsfeedRecommendation? recommendation;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "message_id": messageId,
      "action": action.toJson(),
      "duration_ms": durationMs,
      "source": source?.toJson(),
      "recommendation": recommendation?.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Identifier of the channel chat
  /// * [message_id]: Identifier of the message; pass 0 for newsfeedActionHideChat and newsfeedActionOpenChat if the action isn't related to a message
  /// * [action]: The action
  /// * [duration_ms]: Duration of the action, in milliseconds; for example, the time before returning to the app after a link was opened or the duration of media viewing; 0 if unknown
  /// * [source]: Source of the action; pass null if unknown
  /// * [recommendation]: The newsfeed recommendation that led to the action; pass null if the action isn't related to a recommendation
  SendNewsfeedEvent copyWith({
    int? chatId,
    int? messageId,
    NewsfeedAction? action,
    int? durationMs,
    MessageSource? source,
    NewsfeedRecommendation? recommendation,
  }) =>
      SendNewsfeedEvent(
        chatId: chatId ?? this.chatId,
        messageId: messageId ?? this.messageId,
        action: action ?? this.action,
        durationMs: durationMs ?? this.durationMs,
        source: source ?? this.source,
        recommendation: recommendation ?? this.recommendation,
      );

  /// TDLib object type
  static const String defaultObjectId = 'sendNewsfeedEvent';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
