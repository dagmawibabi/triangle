part of '../tdapi.dart';

/// **TextRange** *(textRange)* - basic class
///
/// Describes a part of a text.
///
/// * [offset]: Offset of the part, in UTF-16 code units.
/// * [length]: Length of the part, in UTF-16 code units.
final class TextRange extends TdObject {
  /// **TextRange** *(textRange)* - basic class
  ///
  /// Describes a part of a text.
  ///
  /// * [offset]: Offset of the part, in UTF-16 code units.
  /// * [length]: Length of the part, in UTF-16 code units.
  const TextRange({
    required this.offset,
    required this.length,
  });

  /// Offset of the part, in UTF-16 code units
  final int offset;

  /// Length of the part, in UTF-16 code units
  final int length;

  /// Parse from a json
  factory TextRange.fromJson(Map<String, dynamic> json) => TextRange(
        offset: json['offset'],
        length: json['length'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "offset": offset,
      "length": length,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [offset]: Offset of the part, in UTF-16 code units
  /// * [length]: Length of the part, in UTF-16 code units
  TextRange copyWith({
    int? offset,
    int? length,
  }) =>
      TextRange(
        offset: offset ?? this.offset,
        length: length ?? this.length,
      );

  /// TDLib object type
  static const String defaultObjectId = 'textRange';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
