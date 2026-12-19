part of '../tdapi.dart';

/// **CommunityAddChatRequests** *(communityAddChatRequests)* - basic class
///
/// Contains a list of requests to add chats to a community.
///
/// * [totalCount]: Approximate total number of requests found.
/// * [requests]: List of the requests.
/// * [nextOffset]: The offset for the next getCommunityAddChatRequests request. If empty, then there are no more results.
final class CommunityAddChatRequests extends TdObject {
  /// **CommunityAddChatRequests** *(communityAddChatRequests)* - basic class
  ///
  /// Contains a list of requests to add chats to a community.
  ///
  /// * [totalCount]: Approximate total number of requests found.
  /// * [requests]: List of the requests.
  /// * [nextOffset]: The offset for the next getCommunityAddChatRequests request. If empty, then there are no more results.
  const CommunityAddChatRequests({
    required this.totalCount,
    required this.requests,
    required this.nextOffset,
    this.extra,
    this.clientId,
  });

  /// Approximate total number of requests found
  final int totalCount;

  /// List of the requests
  final List<CommunityAddChatRequest> requests;

  /// The offset for the next getCommunityAddChatRequests request. If empty, then there are no more results
  final String nextOffset;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory CommunityAddChatRequests.fromJson(Map<String, dynamic> json) =>
      CommunityAddChatRequests(
        totalCount: json['total_count'],
        requests: List<CommunityAddChatRequest>.from((json['requests'] ?? [])
            .map((item) => CommunityAddChatRequest.fromJson(item))
            .toList()),
        nextOffset: json['next_offset'],
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "total_count": totalCount,
      "requests": requests.map((i) => i.toJson()).toList(),
      "next_offset": nextOffset,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [total_count]: Approximate total number of requests found
  /// * [requests]: List of the requests
  /// * [next_offset]: The offset for the next getCommunityAddChatRequests request. If empty, then there are no more results
  CommunityAddChatRequests copyWith({
    int? totalCount,
    List<CommunityAddChatRequest>? requests,
    String? nextOffset,
    dynamic extra,
    int? clientId,
  }) =>
      CommunityAddChatRequests(
        totalCount: totalCount ?? this.totalCount,
        requests: requests ?? this.requests,
        nextOffset: nextOffset ?? this.nextOffset,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'communityAddChatRequests';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
