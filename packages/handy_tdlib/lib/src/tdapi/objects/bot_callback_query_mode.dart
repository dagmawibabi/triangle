part of '../tdapi.dart';

/// **BotCallbackQueryMode** *(botCallbackQueryMode)* - parent
///
/// Describes how callback queries are received by a bot.
sealed class BotCallbackQueryMode extends TdObject {
  /// **BotCallbackQueryMode** *(botCallbackQueryMode)* - parent
  ///
  /// Describes how callback queries are received by a bot.
  const BotCallbackQueryMode();

  /// a BotCallbackQueryMode return type can be :
  /// * [BotCallbackQueryModeDefault]
  /// * [BotCallbackQueryModeAuto]
  /// * [BotCallbackQueryModeInline]
  factory BotCallbackQueryMode.fromJson(Map<String, dynamic> json) {
    switch (json["@type"]) {
      case BotCallbackQueryModeDefault.defaultObjectId:
        return BotCallbackQueryModeDefault.fromJson(json);
      case BotCallbackQueryModeAuto.defaultObjectId:
        return BotCallbackQueryModeAuto.fromJson(json);
      case BotCallbackQueryModeInline.defaultObjectId:
        return BotCallbackQueryModeInline.fromJson(json);
      default:
        throw FormatException(
          "Unknown object ${json["@type"]} (expected child of BotCallbackQueryMode)",
          json,
        );
    }
  }

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson();

  /// Copy instance with no modifications.
  BotCallbackQueryMode copyWith();

  /// TDLib object type
  static const String defaultObjectId = 'botCallbackQueryMode';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotCallbackQueryModeDefault** *(botCallbackQueryModeDefault)* - child of BotCallbackQueryMode
///
/// Callback queries are always received in updateNewCallbackQuery; the message with the button can be inaccessible to the bot.
final class BotCallbackQueryModeDefault extends BotCallbackQueryMode {
  /// **BotCallbackQueryModeDefault** *(botCallbackQueryModeDefault)* - child of BotCallbackQueryMode
  ///
  /// Callback queries are always received in updateNewCallbackQuery; the message with the button can be inaccessible to the bot.
  const BotCallbackQueryModeDefault();

  /// Parse from a json
  factory BotCallbackQueryModeDefault.fromJson(Map<String, dynamic> json) =>
      const BotCallbackQueryModeDefault();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  BotCallbackQueryModeDefault copyWith() => const BotCallbackQueryModeDefault();

  /// TDLib object type
  static const String defaultObjectId = 'botCallbackQueryModeDefault';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotCallbackQueryModeAuto** *(botCallbackQueryModeAuto)* - child of BotCallbackQueryMode
///
/// Callback queries are received in updateNewInlineCallbackQuery instead of updateNewCallbackQuery if the message with the button is inaccessible to the bot.. Rarely, the message can still be inaccessible to the bot in updateNewCallbackQuery.
final class BotCallbackQueryModeAuto extends BotCallbackQueryMode {
  /// **BotCallbackQueryModeAuto** *(botCallbackQueryModeAuto)* - child of BotCallbackQueryMode
  ///
  /// Callback queries are received in updateNewInlineCallbackQuery instead of updateNewCallbackQuery if the message with the button is inaccessible to the bot.. Rarely, the message can still be inaccessible to the bot in updateNewCallbackQuery.
  const BotCallbackQueryModeAuto();

  /// Parse from a json
  factory BotCallbackQueryModeAuto.fromJson(Map<String, dynamic> json) =>
      const BotCallbackQueryModeAuto();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  BotCallbackQueryModeAuto copyWith() => const BotCallbackQueryModeAuto();

  /// TDLib object type
  static const String defaultObjectId = 'botCallbackQueryModeAuto';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotCallbackQueryModeInline** *(botCallbackQueryModeInline)* - child of BotCallbackQueryMode
///
/// Callback queries are always received in updateNewInlineCallbackQuery instead of updateNewCallbackQuery.
final class BotCallbackQueryModeInline extends BotCallbackQueryMode {
  /// **BotCallbackQueryModeInline** *(botCallbackQueryModeInline)* - child of BotCallbackQueryMode
  ///
  /// Callback queries are always received in updateNewInlineCallbackQuery instead of updateNewCallbackQuery.
  const BotCallbackQueryModeInline();

  /// Parse from a json
  factory BotCallbackQueryModeInline.fromJson(Map<String, dynamic> json) =>
      const BotCallbackQueryModeInline();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  BotCallbackQueryModeInline copyWith() => const BotCallbackQueryModeInline();

  /// TDLib object type
  static const String defaultObjectId = 'botCallbackQueryModeInline';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
