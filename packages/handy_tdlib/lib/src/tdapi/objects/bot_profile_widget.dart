part of '../tdapi.dart';

/// **BotProfileWidget** *(botProfileWidget)* - basic class
///
/// Describes a widget that must be shown instead of the bot's profile.
///
/// * [html]: HTML code of the widget.
/// * [publicData]: Public data of the widget.
/// * [chatData]: Data of the widget that is specific to the current user.
/// * [isBotStarted]: True, if the current user has started the bot. If false, then the widget must be initialized. without information about the current user and their TON wallet, and can_send_queries is always false.
/// * [canSendQueries]: True, if the widget can send queries to the bot.
/// * [canSendBackgroundQueries]: True, if the widget can send queries to the bot in the background.
final class BotProfileWidget extends TdObject {
  /// **BotProfileWidget** *(botProfileWidget)* - basic class
  ///
  /// Describes a widget that must be shown instead of the bot's profile.
  ///
  /// * [html]: HTML code of the widget.
  /// * [publicData]: Public data of the widget.
  /// * [chatData]: Data of the widget that is specific to the current user.
  /// * [isBotStarted]: True, if the current user has started the bot. If false, then the widget must be initialized. without information about the current user and their TON wallet, and can_send_queries is always false.
  /// * [canSendQueries]: True, if the widget can send queries to the bot.
  /// * [canSendBackgroundQueries]: True, if the widget can send queries to the bot in the background.
  const BotProfileWidget({
    required this.html,
    required this.publicData,
    required this.chatData,
    required this.isBotStarted,
    required this.canSendQueries,
    required this.canSendBackgroundQueries,
  });

  /// HTML code of the widget
  final String html;

  /// Public data of the widget
  final String publicData;

  /// Data of the widget that is specific to the current user
  final String chatData;

  /// True, if the current user has started the bot. If false, then the widget must be initialized. without information about the current user and their TON wallet, and can_send_queries is always false
  final bool isBotStarted;

  /// True, if the widget can send queries to the bot
  final bool canSendQueries;

  /// True, if the widget can send queries to the bot in the background
  final bool canSendBackgroundQueries;

  /// Parse from a json
  factory BotProfileWidget.fromJson(Map<String, dynamic> json) =>
      BotProfileWidget(
        html: json['html'],
        publicData: json['public_data'],
        chatData: json['chat_data'],
        isBotStarted: json['is_bot_started'],
        canSendQueries: json['can_send_queries'],
        canSendBackgroundQueries: json['can_send_background_queries'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "html": html,
      "public_data": publicData,
      "chat_data": chatData,
      "is_bot_started": isBotStarted,
      "can_send_queries": canSendQueries,
      "can_send_background_queries": canSendBackgroundQueries,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [html]: HTML code of the widget
  /// * [public_data]: Public data of the widget
  /// * [chat_data]: Data of the widget that is specific to the current user
  /// * [is_bot_started]: True, if the current user has started the bot. If false, then the widget must be initialized. without information about the current user and their TON wallet, and can_send_queries is always false
  /// * [can_send_queries]: True, if the widget can send queries to the bot
  /// * [can_send_background_queries]: True, if the widget can send queries to the bot in the background
  BotProfileWidget copyWith({
    String? html,
    String? publicData,
    String? chatData,
    bool? isBotStarted,
    bool? canSendQueries,
    bool? canSendBackgroundQueries,
  }) =>
      BotProfileWidget(
        html: html ?? this.html,
        publicData: publicData ?? this.publicData,
        chatData: chatData ?? this.chatData,
        isBotStarted: isBotStarted ?? this.isBotStarted,
        canSendQueries: canSendQueries ?? this.canSendQueries,
        canSendBackgroundQueries:
            canSendBackgroundQueries ?? this.canSendBackgroundQueries,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botProfileWidget';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
