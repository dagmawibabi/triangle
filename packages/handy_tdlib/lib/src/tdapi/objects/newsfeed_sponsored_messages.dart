part of '../tdapi.dart';

/// **NewsfeedSponsoredMessages** *(newsfeedSponsoredMessages)* - basic class
///
/// Contains a list of sponsored messages to be shown in the newsfeed.
///
/// * [messages]: List of sponsored messages.
/// * [messagesBeforeFirst]: The minimum number of messages from the newsfeed to be shown before the first sponsored message.
/// * [messagesBetween]: The minimum number of messages from the newsfeed to be shown between sponsored messages. Sponsored messages must be shown at least two screens apart.
final class NewsfeedSponsoredMessages extends TdObject {
  /// **NewsfeedSponsoredMessages** *(newsfeedSponsoredMessages)* - basic class
  ///
  /// Contains a list of sponsored messages to be shown in the newsfeed.
  ///
  /// * [messages]: List of sponsored messages.
  /// * [messagesBeforeFirst]: The minimum number of messages from the newsfeed to be shown before the first sponsored message.
  /// * [messagesBetween]: The minimum number of messages from the newsfeed to be shown between sponsored messages. Sponsored messages must be shown at least two screens apart.
  const NewsfeedSponsoredMessages({
    required this.messages,
    required this.messagesBeforeFirst,
    required this.messagesBetween,
    this.extra,
    this.clientId,
  });

  /// List of sponsored messages
  final List<SponsoredMessage> messages;

  /// The minimum number of messages from the newsfeed to be shown before the first sponsored message
  final int messagesBeforeFirst;

  /// The minimum number of messages from the newsfeed to be shown between sponsored messages. Sponsored messages must be shown at least two screens apart
  final int messagesBetween;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory NewsfeedSponsoredMessages.fromJson(Map<String, dynamic> json) =>
      NewsfeedSponsoredMessages(
        messages: List<SponsoredMessage>.from((json['messages'] ?? [])
            .map((item) => SponsoredMessage.fromJson(item))
            .toList()),
        messagesBeforeFirst: json['messages_before_first'],
        messagesBetween: json['messages_between'],
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "messages": messages.map((i) => i.toJson()).toList(),
      "messages_before_first": messagesBeforeFirst,
      "messages_between": messagesBetween,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [messages]: List of sponsored messages
  /// * [messages_before_first]: The minimum number of messages from the newsfeed to be shown before the first sponsored message
  /// * [messages_between]: The minimum number of messages from the newsfeed to be shown between sponsored messages. Sponsored messages must be shown at least two screens apart
  NewsfeedSponsoredMessages copyWith({
    List<SponsoredMessage>? messages,
    int? messagesBeforeFirst,
    int? messagesBetween,
    dynamic extra,
    int? clientId,
  }) =>
      NewsfeedSponsoredMessages(
        messages: messages ?? this.messages,
        messagesBeforeFirst: messagesBeforeFirst ?? this.messagesBeforeFirst,
        messagesBetween: messagesBetween ?? this.messagesBetween,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedSponsoredMessages';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
