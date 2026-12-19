part of '../tdapi.dart';

/// **FixRecognizedTextWithAi** *(fixRecognizedTextWithAi)* - TDLib function
///
/// Fixes text received as a result of speech recognition using an AI model by correcting recognition errors and adding punctuation; must not be used in secret chats.. May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests.
///
/// * [text]: The recognized text.
///
/// [FormattedText] is returned on completion.
final class FixRecognizedTextWithAi extends TdFunction {
  /// **FixRecognizedTextWithAi** *(fixRecognizedTextWithAi)* - TDLib function
  ///
  /// Fixes text received as a result of speech recognition using an AI model by correcting recognition errors and adding punctuation; must not be used in secret chats.. May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests.
  ///
  /// * [text]: The recognized text.
  ///
  /// [FormattedText] is returned on completion.
  const FixRecognizedTextWithAi({
    required this.text,
  });

  /// The recognized text
  final FormattedText text;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "text": text.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [text]: The recognized text
  FixRecognizedTextWithAi copyWith({
    FormattedText? text,
  }) =>
      FixRecognizedTextWithAi(
        text: text ?? this.text,
      );

  /// TDLib object type
  static const String defaultObjectId = 'fixRecognizedTextWithAi';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
