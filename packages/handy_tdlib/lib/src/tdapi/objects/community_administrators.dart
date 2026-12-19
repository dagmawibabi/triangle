part of '../tdapi.dart';

/// **CommunityAdministrators** *(communityAdministrators)* - basic class
///
/// Represents a list of administrators of a community.
///
/// * [administrators]: List of the administrators.
final class CommunityAdministrators extends TdObject {
  /// **CommunityAdministrators** *(communityAdministrators)* - basic class
  ///
  /// Represents a list of administrators of a community.
  ///
  /// * [administrators]: List of the administrators.
  const CommunityAdministrators({
    required this.administrators,
    this.extra,
    this.clientId,
  });

  /// List of the administrators
  final List<CommunityAdministrator> administrators;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory CommunityAdministrators.fromJson(Map<String, dynamic> json) =>
      CommunityAdministrators(
        administrators: List<CommunityAdministrator>.from(
            (json['administrators'] ?? [])
                .map((item) => CommunityAdministrator.fromJson(item))
                .toList()),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "administrators": administrators.map((i) => i.toJson()).toList(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [administrators]: List of the administrators
  CommunityAdministrators copyWith({
    List<CommunityAdministrator>? administrators,
    dynamic extra,
    int? clientId,
  }) =>
      CommunityAdministrators(
        administrators: administrators ?? this.administrators,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'communityAdministrators';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
