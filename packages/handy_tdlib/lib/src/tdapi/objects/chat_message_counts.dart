part of '../tdapi.dart';

/// **ChatMessageCounts** *(chatMessageCounts)* - basic class
///
/// Contains approximate numbers of messages in a chat.
///
/// * [counts]: Approximate number of messages for each of the requested filters in the same order; -1 for the numbers of messages, which are unknown locally, if only local data was requested.
final class ChatMessageCounts extends TdObject {
  /// **ChatMessageCounts** *(chatMessageCounts)* - basic class
  ///
  /// Contains approximate numbers of messages in a chat.
  ///
  /// * [counts]: Approximate number of messages for each of the requested filters in the same order; -1 for the numbers of messages, which are unknown locally, if only local data was requested.
  const ChatMessageCounts({
    required this.counts,
    this.extra,
    this.clientId,
  });

  /// Approximate number of messages for each of the requested filters in the same order; -1 for the numbers of messages, which are unknown locally, if only local data was requested
  final List<int> counts;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory ChatMessageCounts.fromJson(Map<String, dynamic> json) =>
      ChatMessageCounts(
        counts:
            List<int>.from((json['counts'] ?? []).map((item) => item).toList()),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "counts": counts.map((i) => i).toList(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [counts]: Approximate number of messages for each of the requested filters in the same order; -1 for the numbers of messages, which are unknown locally, if only local data was requested
  ChatMessageCounts copyWith({
    List<int>? counts,
    dynamic extra,
    int? clientId,
  }) =>
      ChatMessageCounts(
        counts: counts ?? this.counts,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'chatMessageCounts';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
