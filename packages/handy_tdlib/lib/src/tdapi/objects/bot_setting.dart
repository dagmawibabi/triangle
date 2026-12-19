part of '../tdapi.dart';

/// **BotSetting** *(botSetting)* - parent
///
/// Describes a setting of a bot.
sealed class BotSetting extends TdObject {
  /// **BotSetting** *(botSetting)* - parent
  ///
  /// Describes a setting of a bot.
  const BotSetting();

  /// a BotSetting return type can be :
  /// * [BotSettingIsInline]
  /// * [BotSettingInlineQueryPlaceholder]
  /// * [BotSettingNeedLocation]
  /// * [BotSettingInlineFeedback]
  /// * [BotSettingCanJoinGroups]
  /// * [BotSettingCanReadAllGroupMessages]
  /// * [BotSettingCanConnectToBusiness]
  /// * [BotSettingCanManageBots]
  /// * [BotSettingSupportsGuestQueries]
  /// * [BotSettingIsGuard]
  /// * [BotSettingHasTopics]
  /// * [BotSettingAllowsUsersToCreateTopics]
  /// * [BotSettingHasTopicSidebar]
  /// * [BotSettingCanCommunicateWithBots]
  /// * [BotSettingCallbackQueryMode]
  factory BotSetting.fromJson(Map<String, dynamic> json) {
    switch (json["@type"]) {
      case BotSettingIsInline.defaultObjectId:
        return BotSettingIsInline.fromJson(json);
      case BotSettingInlineQueryPlaceholder.defaultObjectId:
        return BotSettingInlineQueryPlaceholder.fromJson(json);
      case BotSettingNeedLocation.defaultObjectId:
        return BotSettingNeedLocation.fromJson(json);
      case BotSettingInlineFeedback.defaultObjectId:
        return BotSettingInlineFeedback.fromJson(json);
      case BotSettingCanJoinGroups.defaultObjectId:
        return BotSettingCanJoinGroups.fromJson(json);
      case BotSettingCanReadAllGroupMessages.defaultObjectId:
        return BotSettingCanReadAllGroupMessages.fromJson(json);
      case BotSettingCanConnectToBusiness.defaultObjectId:
        return BotSettingCanConnectToBusiness.fromJson(json);
      case BotSettingCanManageBots.defaultObjectId:
        return BotSettingCanManageBots.fromJson(json);
      case BotSettingSupportsGuestQueries.defaultObjectId:
        return BotSettingSupportsGuestQueries.fromJson(json);
      case BotSettingIsGuard.defaultObjectId:
        return BotSettingIsGuard.fromJson(json);
      case BotSettingHasTopics.defaultObjectId:
        return BotSettingHasTopics.fromJson(json);
      case BotSettingAllowsUsersToCreateTopics.defaultObjectId:
        return BotSettingAllowsUsersToCreateTopics.fromJson(json);
      case BotSettingHasTopicSidebar.defaultObjectId:
        return BotSettingHasTopicSidebar.fromJson(json);
      case BotSettingCanCommunicateWithBots.defaultObjectId:
        return BotSettingCanCommunicateWithBots.fromJson(json);
      case BotSettingCallbackQueryMode.defaultObjectId:
        return BotSettingCallbackQueryMode.fromJson(json);
      default:
        throw FormatException(
          "Unknown object ${json["@type"]} (expected child of BotSetting)",
          json,
        );
    }
  }

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson();

  /// Copy instance with no modifications.
  BotSetting copyWith();

  /// TDLib object type
  static const String defaultObjectId = 'botSetting';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingIsInline** *(botSettingIsInline)* - child of BotSetting
///
/// A setting for managing whether the bot supports inline queries.
///
/// * [isInline]: True, if the bot supports inline queries.
final class BotSettingIsInline extends BotSetting {
  /// **BotSettingIsInline** *(botSettingIsInline)* - child of BotSetting
  ///
  /// A setting for managing whether the bot supports inline queries.
  ///
  /// * [isInline]: True, if the bot supports inline queries.
  const BotSettingIsInline({
    required this.isInline,
  });

  /// True, if the bot supports inline queries
  final bool isInline;

  /// Parse from a json
  factory BotSettingIsInline.fromJson(Map<String, dynamic> json) =>
      BotSettingIsInline(
        isInline: json['is_inline'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "is_inline": isInline,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [is_inline]: True, if the bot supports inline queries
  @override
  BotSettingIsInline copyWith({
    bool? isInline,
  }) =>
      BotSettingIsInline(
        isInline: isInline ?? this.isInline,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingIsInline';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingInlineQueryPlaceholder** *(botSettingInlineQueryPlaceholder)* - child of BotSetting
///
/// A setting for managing the placeholder for inline queries to the bot.
///
/// * [placeholder]: Placeholder for inline queries (displayed in the application input field); pass an empty string to use the default placeholder.
final class BotSettingInlineQueryPlaceholder extends BotSetting {
  /// **BotSettingInlineQueryPlaceholder** *(botSettingInlineQueryPlaceholder)* - child of BotSetting
  ///
  /// A setting for managing the placeholder for inline queries to the bot.
  ///
  /// * [placeholder]: Placeholder for inline queries (displayed in the application input field); pass an empty string to use the default placeholder.
  const BotSettingInlineQueryPlaceholder({
    required this.placeholder,
  });

  /// Placeholder for inline queries (displayed in the application input field); pass an empty string to use the default placeholder
  final String placeholder;

  /// Parse from a json
  factory BotSettingInlineQueryPlaceholder.fromJson(
          Map<String, dynamic> json) =>
      BotSettingInlineQueryPlaceholder(
        placeholder: json['placeholder'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "placeholder": placeholder,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [placeholder]: Placeholder for inline queries (displayed in the application input field); pass an empty string to use the default placeholder
  @override
  BotSettingInlineQueryPlaceholder copyWith({
    String? placeholder,
  }) =>
      BotSettingInlineQueryPlaceholder(
        placeholder: placeholder ?? this.placeholder,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingInlineQueryPlaceholder';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingNeedLocation** *(botSettingNeedLocation)* - child of BotSetting
///
/// A setting for managing whether the location of the user is expected to be sent with every inline query to the bot.
///
/// * [needLocation]: True, if the location of the user is expected to be sent with every inline query to the bot.
final class BotSettingNeedLocation extends BotSetting {
  /// **BotSettingNeedLocation** *(botSettingNeedLocation)* - child of BotSetting
  ///
  /// A setting for managing whether the location of the user is expected to be sent with every inline query to the bot.
  ///
  /// * [needLocation]: True, if the location of the user is expected to be sent with every inline query to the bot.
  const BotSettingNeedLocation({
    required this.needLocation,
  });

  /// True, if the location of the user is expected to be sent with every inline query to the bot
  final bool needLocation;

  /// Parse from a json
  factory BotSettingNeedLocation.fromJson(Map<String, dynamic> json) =>
      BotSettingNeedLocation(
        needLocation: json['need_location'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "need_location": needLocation,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [need_location]: True, if the location of the user is expected to be sent with every inline query to the bot
  @override
  BotSettingNeedLocation copyWith({
    bool? needLocation,
  }) =>
      BotSettingNeedLocation(
        needLocation: needLocation ?? this.needLocation,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingNeedLocation';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingInlineFeedback** *(botSettingInlineFeedback)* - child of BotSetting
///
/// A setting for managing the share of chosen inline query results that are received by the bot in updateNewChosenInlineResult.
///
/// * [shareDenominator]: Denominator of the share of chosen inline query results that are received by the bot; the bot receives 1 out of share_denominator chosen results.. Must be one of 1, 10, 100, or 1000; pass 0 to stop receiving chosen inline query results.
final class BotSettingInlineFeedback extends BotSetting {
  /// **BotSettingInlineFeedback** *(botSettingInlineFeedback)* - child of BotSetting
  ///
  /// A setting for managing the share of chosen inline query results that are received by the bot in updateNewChosenInlineResult.
  ///
  /// * [shareDenominator]: Denominator of the share of chosen inline query results that are received by the bot; the bot receives 1 out of share_denominator chosen results.. Must be one of 1, 10, 100, or 1000; pass 0 to stop receiving chosen inline query results.
  const BotSettingInlineFeedback({
    required this.shareDenominator,
  });

  /// Denominator of the share of chosen inline query results that are received by the bot; the bot receives 1 out of share_denominator chosen results.. Must be one of 1, 10, 100, or 1000; pass 0 to stop receiving chosen inline query results
  final int shareDenominator;

  /// Parse from a json
  factory BotSettingInlineFeedback.fromJson(Map<String, dynamic> json) =>
      BotSettingInlineFeedback(
        shareDenominator: json['share_denominator'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "share_denominator": shareDenominator,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [share_denominator]: Denominator of the share of chosen inline query results that are received by the bot; the bot receives 1 out of share_denominator chosen results.. Must be one of 1, 10, 100, or 1000; pass 0 to stop receiving chosen inline query results
  @override
  BotSettingInlineFeedback copyWith({
    int? shareDenominator,
  }) =>
      BotSettingInlineFeedback(
        shareDenominator: shareDenominator ?? this.shareDenominator,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingInlineFeedback';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingCanJoinGroups** *(botSettingCanJoinGroups)* - child of BotSetting
///
/// A setting for managing whether the bot can be invited to basic group and supergroup chats.
///
/// * [canJoinGroups]: True, if the bot can be invited to basic group and supergroup chats.
final class BotSettingCanJoinGroups extends BotSetting {
  /// **BotSettingCanJoinGroups** *(botSettingCanJoinGroups)* - child of BotSetting
  ///
  /// A setting for managing whether the bot can be invited to basic group and supergroup chats.
  ///
  /// * [canJoinGroups]: True, if the bot can be invited to basic group and supergroup chats.
  const BotSettingCanJoinGroups({
    required this.canJoinGroups,
  });

  /// True, if the bot can be invited to basic group and supergroup chats
  final bool canJoinGroups;

  /// Parse from a json
  factory BotSettingCanJoinGroups.fromJson(Map<String, dynamic> json) =>
      BotSettingCanJoinGroups(
        canJoinGroups: json['can_join_groups'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "can_join_groups": canJoinGroups,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [can_join_groups]: True, if the bot can be invited to basic group and supergroup chats
  @override
  BotSettingCanJoinGroups copyWith({
    bool? canJoinGroups,
  }) =>
      BotSettingCanJoinGroups(
        canJoinGroups: canJoinGroups ?? this.canJoinGroups,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingCanJoinGroups';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingCanReadAllGroupMessages** *(botSettingCanReadAllGroupMessages)* - child of BotSetting
///
/// A setting for managing whether the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot.
///
/// * [canReadAllGroupMessages]: True, if the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot.
final class BotSettingCanReadAllGroupMessages extends BotSetting {
  /// **BotSettingCanReadAllGroupMessages** *(botSettingCanReadAllGroupMessages)* - child of BotSetting
  ///
  /// A setting for managing whether the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot.
  ///
  /// * [canReadAllGroupMessages]: True, if the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot.
  const BotSettingCanReadAllGroupMessages({
    required this.canReadAllGroupMessages,
  });

  /// True, if the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot
  final bool canReadAllGroupMessages;

  /// Parse from a json
  factory BotSettingCanReadAllGroupMessages.fromJson(
          Map<String, dynamic> json) =>
      BotSettingCanReadAllGroupMessages(
        canReadAllGroupMessages: json['can_read_all_group_messages'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "can_read_all_group_messages": canReadAllGroupMessages,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [can_read_all_group_messages]: True, if the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot
  @override
  BotSettingCanReadAllGroupMessages copyWith({
    bool? canReadAllGroupMessages,
  }) =>
      BotSettingCanReadAllGroupMessages(
        canReadAllGroupMessages:
            canReadAllGroupMessages ?? this.canReadAllGroupMessages,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingCanReadAllGroupMessages';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingCanConnectToBusiness** *(botSettingCanConnectToBusiness)* - child of BotSetting
///
/// A setting for managing whether the bot supports connection to user accounts for chat automation.
///
/// * [canConnectToBusiness]: True, if the bot supports connection to user accounts for chat automation.
final class BotSettingCanConnectToBusiness extends BotSetting {
  /// **BotSettingCanConnectToBusiness** *(botSettingCanConnectToBusiness)* - child of BotSetting
  ///
  /// A setting for managing whether the bot supports connection to user accounts for chat automation.
  ///
  /// * [canConnectToBusiness]: True, if the bot supports connection to user accounts for chat automation.
  const BotSettingCanConnectToBusiness({
    required this.canConnectToBusiness,
  });

  /// True, if the bot supports connection to user accounts for chat automation
  final bool canConnectToBusiness;

  /// Parse from a json
  factory BotSettingCanConnectToBusiness.fromJson(Map<String, dynamic> json) =>
      BotSettingCanConnectToBusiness(
        canConnectToBusiness: json['can_connect_to_business'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "can_connect_to_business": canConnectToBusiness,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [can_connect_to_business]: True, if the bot supports connection to user accounts for chat automation
  @override
  BotSettingCanConnectToBusiness copyWith({
    bool? canConnectToBusiness,
  }) =>
      BotSettingCanConnectToBusiness(
        canConnectToBusiness: canConnectToBusiness ?? this.canConnectToBusiness,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingCanConnectToBusiness';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingCanManageBots** *(botSettingCanManageBots)* - child of BotSetting
///
/// A setting for managing whether the bot can manage other bots.
///
/// * [canManageBots]: True, if the bot can manage other bots.
final class BotSettingCanManageBots extends BotSetting {
  /// **BotSettingCanManageBots** *(botSettingCanManageBots)* - child of BotSetting
  ///
  /// A setting for managing whether the bot can manage other bots.
  ///
  /// * [canManageBots]: True, if the bot can manage other bots.
  const BotSettingCanManageBots({
    required this.canManageBots,
  });

  /// True, if the bot can manage other bots
  final bool canManageBots;

  /// Parse from a json
  factory BotSettingCanManageBots.fromJson(Map<String, dynamic> json) =>
      BotSettingCanManageBots(
        canManageBots: json['can_manage_bots'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "can_manage_bots": canManageBots,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [can_manage_bots]: True, if the bot can manage other bots
  @override
  BotSettingCanManageBots copyWith({
    bool? canManageBots,
  }) =>
      BotSettingCanManageBots(
        canManageBots: canManageBots ?? this.canManageBots,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingCanManageBots';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingSupportsGuestQueries** *(botSettingSupportsGuestQueries)* - child of BotSetting
///
/// A setting for managing whether the bot can be queried by username from any non-secret chat.
///
/// * [supportsGuestQueries]: True, if the bot can be queried by username from any non-secret chat.
final class BotSettingSupportsGuestQueries extends BotSetting {
  /// **BotSettingSupportsGuestQueries** *(botSettingSupportsGuestQueries)* - child of BotSetting
  ///
  /// A setting for managing whether the bot can be queried by username from any non-secret chat.
  ///
  /// * [supportsGuestQueries]: True, if the bot can be queried by username from any non-secret chat.
  const BotSettingSupportsGuestQueries({
    required this.supportsGuestQueries,
  });

  /// True, if the bot can be queried by username from any non-secret chat
  final bool supportsGuestQueries;

  /// Parse from a json
  factory BotSettingSupportsGuestQueries.fromJson(Map<String, dynamic> json) =>
      BotSettingSupportsGuestQueries(
        supportsGuestQueries: json['supports_guest_queries'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "supports_guest_queries": supportsGuestQueries,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [supports_guest_queries]: True, if the bot can be queried by username from any non-secret chat
  @override
  BotSettingSupportsGuestQueries copyWith({
    bool? supportsGuestQueries,
  }) =>
      BotSettingSupportsGuestQueries(
        supportsGuestQueries: supportsGuestQueries ?? this.supportsGuestQueries,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingSupportsGuestQueries';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingIsGuard** *(botSettingIsGuard)* - child of BotSetting
///
/// A setting for managing whether the bot can be set as a guard bot in supergroup chats.
///
/// * [isGuard]: True, if the bot can be set as a guard bot in supergroup chats.
final class BotSettingIsGuard extends BotSetting {
  /// **BotSettingIsGuard** *(botSettingIsGuard)* - child of BotSetting
  ///
  /// A setting for managing whether the bot can be set as a guard bot in supergroup chats.
  ///
  /// * [isGuard]: True, if the bot can be set as a guard bot in supergroup chats.
  const BotSettingIsGuard({
    required this.isGuard,
  });

  /// True, if the bot can be set as a guard bot in supergroup chats
  final bool isGuard;

  /// Parse from a json
  factory BotSettingIsGuard.fromJson(Map<String, dynamic> json) =>
      BotSettingIsGuard(
        isGuard: json['is_guard'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "is_guard": isGuard,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [is_guard]: True, if the bot can be set as a guard bot in supergroup chats
  @override
  BotSettingIsGuard copyWith({
    bool? isGuard,
  }) =>
      BotSettingIsGuard(
        isGuard: isGuard ?? this.isGuard,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingIsGuard';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingHasTopics** *(botSettingHasTopics)* - child of BotSetting
///
/// A setting for managing whether the bot has topics.
///
/// * [hasTopics]: True, if the bot has topics.
final class BotSettingHasTopics extends BotSetting {
  /// **BotSettingHasTopics** *(botSettingHasTopics)* - child of BotSetting
  ///
  /// A setting for managing whether the bot has topics.
  ///
  /// * [hasTopics]: True, if the bot has topics.
  const BotSettingHasTopics({
    required this.hasTopics,
  });

  /// True, if the bot has topics
  final bool hasTopics;

  /// Parse from a json
  factory BotSettingHasTopics.fromJson(Map<String, dynamic> json) =>
      BotSettingHasTopics(
        hasTopics: json['has_topics'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "has_topics": hasTopics,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [has_topics]: True, if the bot has topics
  @override
  BotSettingHasTopics copyWith({
    bool? hasTopics,
  }) =>
      BotSettingHasTopics(
        hasTopics: hasTopics ?? this.hasTopics,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingHasTopics';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingAllowsUsersToCreateTopics** *(botSettingAllowsUsersToCreateTopics)* - child of BotSetting
///
/// A setting for managing whether users can create and delete topics in the chat with the bot.
///
/// * [allowsUsersToCreateTopics]: True, if users can create and delete topics in the chat with the bot.
final class BotSettingAllowsUsersToCreateTopics extends BotSetting {
  /// **BotSettingAllowsUsersToCreateTopics** *(botSettingAllowsUsersToCreateTopics)* - child of BotSetting
  ///
  /// A setting for managing whether users can create and delete topics in the chat with the bot.
  ///
  /// * [allowsUsersToCreateTopics]: True, if users can create and delete topics in the chat with the bot.
  const BotSettingAllowsUsersToCreateTopics({
    required this.allowsUsersToCreateTopics,
  });

  /// True, if users can create and delete topics in the chat with the bot
  final bool allowsUsersToCreateTopics;

  /// Parse from a json
  factory BotSettingAllowsUsersToCreateTopics.fromJson(
          Map<String, dynamic> json) =>
      BotSettingAllowsUsersToCreateTopics(
        allowsUsersToCreateTopics: json['allows_users_to_create_topics'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "allows_users_to_create_topics": allowsUsersToCreateTopics,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [allows_users_to_create_topics]: True, if users can create and delete topics in the chat with the bot
  @override
  BotSettingAllowsUsersToCreateTopics copyWith({
    bool? allowsUsersToCreateTopics,
  }) =>
      BotSettingAllowsUsersToCreateTopics(
        allowsUsersToCreateTopics:
            allowsUsersToCreateTopics ?? this.allowsUsersToCreateTopics,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingAllowsUsersToCreateTopics';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingHasTopicSidebar** *(botSettingHasTopicSidebar)* - child of BotSetting
///
/// A setting for managing whether topics of the bot are shown in a sidebar.
///
/// * [hasTopicSidebar]: True, if the bot has topics, which are shown in a sidebar.
final class BotSettingHasTopicSidebar extends BotSetting {
  /// **BotSettingHasTopicSidebar** *(botSettingHasTopicSidebar)* - child of BotSetting
  ///
  /// A setting for managing whether topics of the bot are shown in a sidebar.
  ///
  /// * [hasTopicSidebar]: True, if the bot has topics, which are shown in a sidebar.
  const BotSettingHasTopicSidebar({
    required this.hasTopicSidebar,
  });

  /// True, if the bot has topics, which are shown in a sidebar
  final bool hasTopicSidebar;

  /// Parse from a json
  factory BotSettingHasTopicSidebar.fromJson(Map<String, dynamic> json) =>
      BotSettingHasTopicSidebar(
        hasTopicSidebar: json['has_topic_sidebar'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "has_topic_sidebar": hasTopicSidebar,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [has_topic_sidebar]: True, if the bot has topics, which are shown in a sidebar
  @override
  BotSettingHasTopicSidebar copyWith({
    bool? hasTopicSidebar,
  }) =>
      BotSettingHasTopicSidebar(
        hasTopicSidebar: hasTopicSidebar ?? this.hasTopicSidebar,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingHasTopicSidebar';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingCanCommunicateWithBots** *(botSettingCanCommunicateWithBots)* - child of BotSetting
///
/// A setting for managing whether the bot can communicate with other bots in groups, private chats, and through business accounts.
///
/// * [canCommunicateWithBots]: True, if the bot can communicate with other bots in groups, private chats, and through business accounts.
final class BotSettingCanCommunicateWithBots extends BotSetting {
  /// **BotSettingCanCommunicateWithBots** *(botSettingCanCommunicateWithBots)* - child of BotSetting
  ///
  /// A setting for managing whether the bot can communicate with other bots in groups, private chats, and through business accounts.
  ///
  /// * [canCommunicateWithBots]: True, if the bot can communicate with other bots in groups, private chats, and through business accounts.
  const BotSettingCanCommunicateWithBots({
    required this.canCommunicateWithBots,
  });

  /// True, if the bot can communicate with other bots in groups, private chats, and through business accounts
  final bool canCommunicateWithBots;

  /// Parse from a json
  factory BotSettingCanCommunicateWithBots.fromJson(
          Map<String, dynamic> json) =>
      BotSettingCanCommunicateWithBots(
        canCommunicateWithBots: json['can_communicate_with_bots'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "can_communicate_with_bots": canCommunicateWithBots,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [can_communicate_with_bots]: True, if the bot can communicate with other bots in groups, private chats, and through business accounts
  @override
  BotSettingCanCommunicateWithBots copyWith({
    bool? canCommunicateWithBots,
  }) =>
      BotSettingCanCommunicateWithBots(
        canCommunicateWithBots:
            canCommunicateWithBots ?? this.canCommunicateWithBots,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingCanCommunicateWithBots';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **BotSettingCallbackQueryMode** *(botSettingCallbackQueryMode)* - child of BotSetting
///
/// A setting for managing how callback queries are received by the bot.
///
/// * [mode]: The new mode.
final class BotSettingCallbackQueryMode extends BotSetting {
  /// **BotSettingCallbackQueryMode** *(botSettingCallbackQueryMode)* - child of BotSetting
  ///
  /// A setting for managing how callback queries are received by the bot.
  ///
  /// * [mode]: The new mode.
  const BotSettingCallbackQueryMode({
    required this.mode,
  });

  /// The new mode
  final BotCallbackQueryMode mode;

  /// Parse from a json
  factory BotSettingCallbackQueryMode.fromJson(Map<String, dynamic> json) =>
      BotSettingCallbackQueryMode(
        mode: BotCallbackQueryMode.fromJson(json['mode']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "mode": mode.toJson(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [mode]: The new mode
  @override
  BotSettingCallbackQueryMode copyWith({
    BotCallbackQueryMode? mode,
  }) =>
      BotSettingCallbackQueryMode(
        mode: mode ?? this.mode,
      );

  /// TDLib object type
  static const String defaultObjectId = 'botSettingCallbackQueryMode';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
