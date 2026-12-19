part of '../tdapi.dart';

/// **GetChatMessageCounts** *(getChatMessageCounts)* - TDLib function
///
/// Returns approximate numbers of messages of the specified types in the chat or its topic.
///
/// * [chatId]: Identifier of the chat in which to count messages.
/// * [topicId]: Pass a topic identifier to get the numbers of messages only in a specific topic; pass null to get the numbers of messages in all topics; message threads aren't supported *(optional)*.
/// * [filters]: Filters for message content; searchMessagesFilterEmpty is unsupported in this function.
/// * [returnLocal]: Pass true to get the numbers of messages without sending network requests; -1 is returned for the numbers of messages, which are unknown locally.
///
/// [ChatMessageCounts] is returned on completion.
final class GetChatMessageCounts extends TdFunction {
  /// **GetChatMessageCounts** *(getChatMessageCounts)* - TDLib function
  ///
  /// Returns approximate numbers of messages of the specified types in the chat or its topic.
  ///
  /// * [chatId]: Identifier of the chat in which to count messages.
  /// * [topicId]: Pass a topic identifier to get the numbers of messages only in a specific topic; pass null to get the numbers of messages in all topics; message threads aren't supported *(optional)*.
  /// * [filters]: Filters for message content; searchMessagesFilterEmpty is unsupported in this function.
  /// * [returnLocal]: Pass true to get the numbers of messages without sending network requests; -1 is returned for the numbers of messages, which are unknown locally.
  ///
  /// [ChatMessageCounts] is returned on completion.
  const GetChatMessageCounts({
    required this.chatId,
    this.topicId,
    required this.filters,
    required this.returnLocal,
  });

  /// Identifier of the chat in which to count messages
  final int chatId;

  /// Pass a topic identifier to get the numbers of messages only in a specific topic; pass null to get the numbers of messages in all topics; message threads aren't supported
  final MessageTopic? topicId;

  /// Filters for message content; searchMessagesFilterEmpty is unsupported in this function
  final List<SearchMessagesFilter> filters;

  /// Pass true to get the numbers of messages without sending network requests; -1 is returned for the numbers of messages, which are unknown locally
  final bool returnLocal;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "topic_id": topicId?.toJson(),
      "filters": filters.map((i) => i.toJson()).toList(),
      "return_local": returnLocal,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Identifier of the chat in which to count messages
  /// * [topic_id]: Pass a topic identifier to get the numbers of messages only in a specific topic; pass null to get the numbers of messages in all topics; message threads aren't supported
  /// * [filters]: Filters for message content; searchMessagesFilterEmpty is unsupported in this function
  /// * [return_local]: Pass true to get the numbers of messages without sending network requests; -1 is returned for the numbers of messages, which are unknown locally
  GetChatMessageCounts copyWith({
    int? chatId,
    MessageTopic? topicId,
    List<SearchMessagesFilter>? filters,
    bool? returnLocal,
  }) =>
      GetChatMessageCounts(
        chatId: chatId ?? this.chatId,
        topicId: topicId ?? this.topicId,
        filters: filters ?? this.filters,
        returnLocal: returnLocal ?? this.returnLocal,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getChatMessageCounts';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
