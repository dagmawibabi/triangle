part of '../tdapi.dart';

/// **TextRanges** *(textRanges)* - basic class
///
/// Contains a list of text parts.
///
/// * [ranges]: List of text parts.
final class TextRanges extends TdObject {
  /// **TextRanges** *(textRanges)* - basic class
  ///
  /// Contains a list of text parts.
  ///
  /// * [ranges]: List of text parts.
  const TextRanges({
    required this.ranges,
    this.extra,
    this.clientId,
  });

  /// List of text parts
  final List<TextRange> ranges;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory TextRanges.fromJson(Map<String, dynamic> json) => TextRanges(
        ranges: List<TextRange>.from((json['ranges'] ?? [])
            .map((item) => TextRange.fromJson(item))
            .toList()),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "ranges": ranges.map((i) => i.toJson()).toList(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [ranges]: List of text parts
  TextRanges copyWith({
    List<TextRange>? ranges,
    dynamic extra,
    int? clientId,
  }) =>
      TextRanges(
        ranges: ranges ?? this.ranges,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'textRanges';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
