part of '../tdapi.dart';

/// **GetSuitableCommunityChats** *(getSuitableCommunityChats)* - TDLib function
///
/// Returns a list of supergroup and channel chats owned by the current user that can be added to a community.
///
/// [Chats] is returned on completion.
final class GetSuitableCommunityChats extends TdFunction {
  /// **GetSuitableCommunityChats** *(getSuitableCommunityChats)* - TDLib function
  ///
  /// Returns a list of supergroup and channel chats owned by the current user that can be added to a community.
  ///
  /// [Chats] is returned on completion.
  const GetSuitableCommunityChats();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "@extra": extra,
    };
  }

  /// Copy instance with no modifications.
  GetSuitableCommunityChats copyWith() => const GetSuitableCommunityChats();

  /// TDLib object type
  static const String defaultObjectId = 'getSuitableCommunityChats';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
