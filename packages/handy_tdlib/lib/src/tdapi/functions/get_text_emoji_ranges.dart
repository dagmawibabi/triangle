part of '../tdapi.dart';

/// **GetTextEmojiRanges** *(getTextEmojiRanges)* - TDLib function
///
/// Returns positions of all emoji found in the text in order of their appearance. Can be called synchronously.
///
/// * [text]: The text in which to look for emoji.
///
/// [TextRanges] is returned on completion.
final class GetTextEmojiRanges extends TdFunction {
  /// **GetTextEmojiRanges** *(getTextEmojiRanges)* - TDLib function
  ///
  /// Returns positions of all emoji found in the text in order of their appearance. Can be called synchronously.
  ///
  /// * [text]: The text in which to look for emoji.
  ///
  /// [TextRanges] is returned on completion.
  const GetTextEmojiRanges({
    required this.text,
  });

  /// The text in which to look for emoji
  final String text;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "text": text,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [text]: The text in which to look for emoji
  GetTextEmojiRanges copyWith({
    String? text,
  }) =>
      GetTextEmojiRanges(
        text: text ?? this.text,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getTextEmojiRanges';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
