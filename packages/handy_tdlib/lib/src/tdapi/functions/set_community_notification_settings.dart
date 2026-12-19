part of '../tdapi.dart';

/// **SetCommunityNotificationSettings** *(setCommunityNotificationSettings)* - TDLib function
///
/// Changes notification settings of a community.
///
/// * [communityId]: Identifier of the community.
/// * [notificationSettings]: New notification settings for the community.
///
/// [Ok] is returned on completion.
final class SetCommunityNotificationSettings extends TdFunction {
  /// **SetCommunityNotificationSettings** *(setCommunityNotificationSettings)* - TDLib function
  ///
  /// Changes notification settings of a community.
  ///
  /// * [communityId]: Identifier of the community.
  /// * [notificationSettings]: New notification settings for the community.
  ///
  /// [Ok] is returned on completion.
  const SetCommunityNotificationSettings({
    required this.communityId,
    required this.notificationSettings,
  });

  /// Identifier of the community
  final int communityId;

  /// New notification settings for the community
  final ChatNotificationSettings notificationSettings;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "notification_settings": notificationSettings.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [notification_settings]: New notification settings for the community
  SetCommunityNotificationSettings copyWith({
    int? communityId,
    ChatNotificationSettings? notificationSettings,
  }) =>
      SetCommunityNotificationSettings(
        communityId: communityId ?? this.communityId,
        notificationSettings: notificationSettings ?? this.notificationSettings,
      );

  /// TDLib object type
  static const String defaultObjectId = 'setCommunityNotificationSettings';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
