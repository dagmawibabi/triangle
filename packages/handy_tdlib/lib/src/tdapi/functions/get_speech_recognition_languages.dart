part of '../tdapi.dart';

/// **GetSpeechRecognitionLanguages** *(getSpeechRecognitionLanguages)* - TDLib function
///
/// Returns the 1-3 most probable languages of speech in voice notes.
///
/// * [chatId]: Identifier of the chat; pass 0 if none.
///
/// [SpeechRecognitionLanguages] is returned on completion.
final class GetSpeechRecognitionLanguages extends TdFunction {
  /// **GetSpeechRecognitionLanguages** *(getSpeechRecognitionLanguages)* - TDLib function
  ///
  /// Returns the 1-3 most probable languages of speech in voice notes.
  ///
  /// * [chatId]: Identifier of the chat; pass 0 if none.
  ///
  /// [SpeechRecognitionLanguages] is returned on completion.
  const GetSpeechRecognitionLanguages({
    required this.chatId,
  });

  /// Identifier of the chat; pass 0 if none
  final int chatId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Identifier of the chat; pass 0 if none
  GetSpeechRecognitionLanguages copyWith({
    int? chatId,
  }) =>
      GetSpeechRecognitionLanguages(
        chatId: chatId ?? this.chatId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getSpeechRecognitionLanguages';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
