part of '../tdapi.dart';

/// **InviteUsersToBot** *(inviteUsersToBot)* - TDLib function
///
/// Invites users to private chats with a bot owned by the current user. Can be called only if userTypeBot.can_be_edited == true.. Each invited user will receive a message of the type messageBotInvite, and the bot will be able to send messages to that user. The request succeeds if at least one user was invited.
///
/// * [botUserId]: Identifier of the bot.
/// * [userIds]: Identifiers of the users to invite; 1-10 different users.
///
/// [Ok] is returned on completion.
final class InviteUsersToBot extends TdFunction {
  /// **InviteUsersToBot** *(inviteUsersToBot)* - TDLib function
  ///
  /// Invites users to private chats with a bot owned by the current user. Can be called only if userTypeBot.can_be_edited == true.. Each invited user will receive a message of the type messageBotInvite, and the bot will be able to send messages to that user. The request succeeds if at least one user was invited.
  ///
  /// * [botUserId]: Identifier of the bot.
  /// * [userIds]: Identifiers of the users to invite; 1-10 different users.
  ///
  /// [Ok] is returned on completion.
  const InviteUsersToBot({
    required this.botUserId,
    required this.userIds,
  });

  /// Identifier of the bot
  final int botUserId;

  /// Identifiers of the users to invite; 1-10 different users
  final List<int> userIds;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "bot_user_id": botUserId,
      "user_ids": userIds.map((i) => i).toList(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [bot_user_id]: Identifier of the bot
  /// * [user_ids]: Identifiers of the users to invite; 1-10 different users
  InviteUsersToBot copyWith({
    int? botUserId,
    List<int>? userIds,
  }) =>
      InviteUsersToBot(
        botUserId: botUserId ?? this.botUserId,
        userIds: userIds ?? this.userIds,
      );

  /// TDLib object type
  static const String defaultObjectId = 'inviteUsersToBot';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
