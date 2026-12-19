part of '../tdapi.dart';

/// **Communities** *(communities)* - basic class
///
/// Represents a list of communities.
///
/// * [communityIds]: List of community identifiers.
final class Communities extends TdObject {
  /// **Communities** *(communities)* - basic class
  ///
  /// Represents a list of communities.
  ///
  /// * [communityIds]: List of community identifiers.
  const Communities({
    required this.communityIds,
    this.extra,
    this.clientId,
  });

  /// List of community identifiers
  final List<int> communityIds;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory Communities.fromJson(Map<String, dynamic> json) => Communities(
        communityIds: List<int>.from(
            (json['community_ids'] ?? []).map((item) => item).toList()),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "community_ids": communityIds.map((i) => i).toList(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [community_ids]: List of community identifiers
  Communities copyWith({
    List<int>? communityIds,
    dynamic extra,
    int? clientId,
  }) =>
      Communities(
        communityIds: communityIds ?? this.communityIds,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'communities';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
