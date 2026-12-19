part of '../tdapi.dart';

/// **ProcessCommunityAddChatRequests** *(processCommunityAddChatRequests)* - TDLib function
///
/// Handles all pending requests to add chats to a community; requires can_edit_chat_list administrator right in the community.
///
/// * [communityId]: Identifier of the community.
/// * [approve]: Pass true to approve all requests and add the chats to the community; pass false to decline them.
///
/// [Ok] is returned on completion.
final class ProcessCommunityAddChatRequests extends TdFunction {
  /// **ProcessCommunityAddChatRequests** *(processCommunityAddChatRequests)* - TDLib function
  ///
  /// Handles all pending requests to add chats to a community; requires can_edit_chat_list administrator right in the community.
  ///
  /// * [communityId]: Identifier of the community.
  /// * [approve]: Pass true to approve all requests and add the chats to the community; pass false to decline them.
  ///
  /// [Ok] is returned on completion.
  const ProcessCommunityAddChatRequests({
    required this.communityId,
    required this.approve,
  });

  /// Identifier of the community
  final int communityId;

  /// Pass true to approve all requests and add the chats to the community; pass false to decline them
  final bool approve;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "approve": approve,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [approve]: Pass true to approve all requests and add the chats to the community; pass false to decline them
  ProcessCommunityAddChatRequests copyWith({
    int? communityId,
    bool? approve,
  }) =>
      ProcessCommunityAddChatRequests(
        communityId: communityId ?? this.communityId,
        approve: approve ?? this.approve,
      );

  /// TDLib object type
  static const String defaultObjectId = 'processCommunityAddChatRequests';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
