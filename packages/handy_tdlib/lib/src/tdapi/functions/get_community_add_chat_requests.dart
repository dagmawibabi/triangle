part of '../tdapi.dart';

/// **GetCommunityAddChatRequests** *(getCommunityAddChatRequests)* - TDLib function
///
/// Returns pending requests to add chats to a community. Administrators of the community with can_edit_chat_list administrator right receive all requests;. other users receive only requests sent by them.
///
/// * [communityId]: Identifier of the community.
/// * [offset]: Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results.
/// * [limit]: The maximum number of requests to return.
///
/// [CommunityAddChatRequests] is returned on completion.
final class GetCommunityAddChatRequests extends TdFunction {
  /// **GetCommunityAddChatRequests** *(getCommunityAddChatRequests)* - TDLib function
  ///
  /// Returns pending requests to add chats to a community. Administrators of the community with can_edit_chat_list administrator right receive all requests;. other users receive only requests sent by them.
  ///
  /// * [communityId]: Identifier of the community.
  /// * [offset]: Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results.
  /// * [limit]: The maximum number of requests to return.
  ///
  /// [CommunityAddChatRequests] is returned on completion.
  const GetCommunityAddChatRequests({
    required this.communityId,
    required this.offset,
    required this.limit,
  });

  /// Identifier of the community
  final int communityId;

  /// Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
  final String offset;

  /// The maximum number of requests to return
  final int limit;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "community_id": communityId,
      "offset": offset,
      "limit": limit,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_id]: Identifier of the community
  /// * [offset]: Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
  /// * [limit]: The maximum number of requests to return
  GetCommunityAddChatRequests copyWith({
    int? communityId,
    String? offset,
    int? limit,
  }) =>
      GetCommunityAddChatRequests(
        communityId: communityId ?? this.communityId,
        offset: offset ?? this.offset,
        limit: limit ?? this.limit,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getCommunityAddChatRequests';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
