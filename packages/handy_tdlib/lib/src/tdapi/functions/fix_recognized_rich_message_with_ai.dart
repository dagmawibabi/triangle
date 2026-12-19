part of '../tdapi.dart';

/// **FixRecognizedRichMessageWithAi** *(fixRecognizedRichMessageWithAi)* - TDLib function
///
/// Fixes a rich message with text received as a result of speech recognition using an AI model by correcting recognition errors and adding punctuation.. May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests.
///
/// * [message]: The message with the recognized text.
///
/// [RichMessage] is returned on completion.
final class FixRecognizedRichMessageWithAi extends TdFunction {
  /// **FixRecognizedRichMessageWithAi** *(fixRecognizedRichMessageWithAi)* - TDLib function
  ///
  /// Fixes a rich message with text received as a result of speech recognition using an AI model by correcting recognition errors and adding punctuation.. May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests.
  ///
  /// * [message]: The message with the recognized text.
  ///
  /// [RichMessage] is returned on completion.
  const FixRecognizedRichMessageWithAi({
    required this.message,
  });

  /// The message with the recognized text
  final InputRichMessage message;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "message": message.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [message]: The message with the recognized text
  FixRecognizedRichMessageWithAi copyWith({
    InputRichMessage? message,
  }) =>
      FixRecognizedRichMessageWithAi(
        message: message ?? this.message,
      );

  /// TDLib object type
  static const String defaultObjectId = 'fixRecognizedRichMessageWithAi';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
