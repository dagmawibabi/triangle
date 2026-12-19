part of '../tdapi.dart';

/// **ToggleChatIsHiddenFromChatLists** *(toggleChatIsHiddenFromChatLists)* - TDLib function
///
/// Changes whether a channel chat is hidden from chat lists, so that its messages are shown only in the newsfeed.. Can be used to join a channel to show it only in the newsfeed. Can be used only if getOption("is_newsfeed_available").. If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users.
///
/// * [chatId]: Chat identifier of the channel.
/// * [isHiddenFromChatLists]: Pass true to hide the channel from chat lists; pass false to show it in chat lists.
///
/// [ChatJoinResult] is returned on completion.
final class ToggleChatIsHiddenFromChatLists extends TdFunction {
  /// **ToggleChatIsHiddenFromChatLists** *(toggleChatIsHiddenFromChatLists)* - TDLib function
  ///
  /// Changes whether a channel chat is hidden from chat lists, so that its messages are shown only in the newsfeed.. Can be used to join a channel to show it only in the newsfeed. Can be used only if getOption("is_newsfeed_available").. If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users.
  ///
  /// * [chatId]: Chat identifier of the channel.
  /// * [isHiddenFromChatLists]: Pass true to hide the channel from chat lists; pass false to show it in chat lists.
  ///
  /// [ChatJoinResult] is returned on completion.
  const ToggleChatIsHiddenFromChatLists({
    required this.chatId,
    required this.isHiddenFromChatLists,
  });

  /// Chat identifier of the channel
  final int chatId;

  /// Pass true to hide the channel from chat lists; pass false to show it in chat lists
  final bool isHiddenFromChatLists;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "is_hidden_from_chat_lists": isHiddenFromChatLists,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Chat identifier of the channel
  /// * [is_hidden_from_chat_lists]: Pass true to hide the channel from chat lists; pass false to show it in chat lists
  ToggleChatIsHiddenFromChatLists copyWith({
    int? chatId,
    bool? isHiddenFromChatLists,
  }) =>
      ToggleChatIsHiddenFromChatLists(
        chatId: chatId ?? this.chatId,
        isHiddenFromChatLists:
            isHiddenFromChatLists ?? this.isHiddenFromChatLists,
      );

  /// TDLib object type
  static const String defaultObjectId = 'toggleChatIsHiddenFromChatLists';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
