part of '../tdapi.dart';

/// **ToggleCommunityAreChatsCollapsed** *(toggleCommunityAreChatsCollapsed)* - TDLib function
///
/// Changes whether all chats of a community are collapsed into one entry in the chat list. If the chats are expanded, then the community is removed from all chat folders.
///
/// * [communityId]: Identifier of the community.
/// * [areChatsCollapsed]: Pass true to collapse all chats of the community into one entry in the chat list.
///
/// [Ok] is returned on completion.
final class ToggleCommunityAreChatsCollapsed extends TdFunction {
  /// **ToggleCommunityAreChatsCollapsed** *(toggleCommunityAreChatsCollapsed)* - TDLib function
  ///
  /// Changes whether all chats of a community are collapsed into one entry in the chat list. If the chats are expanded, then the community is removed from all chat folders.
  ///
  /// * [communityId]: Identifier of the community.
  /// * [areChatsCollapsed]: Pass true to collapse all chats of the community into one entry in the chat list.
  ///
  /// [Ok] is returned on completion.
  const ToggleCommunityAreChatsCollapsed({
    required this.communityId,
    required this.areChatsCollapsed,
  });

  /// Identifier of the community
  final int communityId;

  /// Pass true to collapse all chats of the community into one entry in the chat list
  final bool areChatsCollapsed;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "are_chats_collapsed": areChatsCollapsed,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [are_chats_collapsed]: Pass true to collapse all chats of the community into one entry in the chat list
  ToggleCommunityAreChatsCollapsed copyWith({
    int? communityId,
    bool? areChatsCollapsed,
  }) =>
      ToggleCommunityAreChatsCollapsed(
        communityId: communityId ?? this.communityId,
        areChatsCollapsed: areChatsCollapsed ?? this.areChatsCollapsed,
      );

  /// TDLib object type
  static const String defaultObjectId = 'toggleCommunityAreChatsCollapsed';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
