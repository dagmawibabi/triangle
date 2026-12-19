part of '../tdapi.dart';

/// **CommunityAddChatRequest** *(communityAddChatRequest)* - basic class
///
/// Describes a request to add a chat to a community.
///
/// * [chatId]: Identifier of the chat to be added.
/// * [isHidden]: True, if the chat will be visible only to administrators of the community.
/// * [senderUserId]: Identifier of the user who sent the request.
/// * [date]: Point in time (Unix timestamp) when the request was sent.
final class CommunityAddChatRequest extends TdObject {
  /// **CommunityAddChatRequest** *(communityAddChatRequest)* - basic class
  ///
  /// Describes a request to add a chat to a community.
  ///
  /// * [chatId]: Identifier of the chat to be added.
  /// * [isHidden]: True, if the chat will be visible only to administrators of the community.
  /// * [senderUserId]: Identifier of the user who sent the request.
  /// * [date]: Point in time (Unix timestamp) when the request was sent.
  const CommunityAddChatRequest({
    required this.chatId,
    required this.isHidden,
    required this.senderUserId,
    required this.date,
  });

  /// Identifier of the chat to be added
  final int chatId;

  /// True, if the chat will be visible only to administrators of the community
  final bool isHidden;

  /// Identifier of the user who sent the request
  final int senderUserId;

  /// Point in time (Unix timestamp) when the request was sent
  final int date;

  /// Parse from a json
  factory CommunityAddChatRequest.fromJson(Map<String, dynamic> json) =>
      CommunityAddChatRequest(
        chatId: json['chat_id'],
        isHidden: json['is_hidden'],
        senderUserId: json['sender_user_id'],
        date: json['date'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "is_hidden": isHidden,
      "sender_user_id": senderUserId,
      "date": date,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Identifier of the chat to be added
  /// * [is_hidden]: True, if the chat will be visible only to administrators of the community
  /// * [sender_user_id]: Identifier of the user who sent the request
  /// * [date]: Point in time (Unix timestamp) when the request was sent
  CommunityAddChatRequest copyWith({
    int? chatId,
    bool? isHidden,
    int? senderUserId,
    int? date,
  }) =>
      CommunityAddChatRequest(
        chatId: chatId ?? this.chatId,
        isHidden: isHidden ?? this.isHidden,
        senderUserId: senderUserId ?? this.senderUserId,
        date: date ?? this.date,
      );

  /// TDLib object type
  static const String defaultObjectId = 'communityAddChatRequest';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
