part of '../tdapi.dart';

/// **RecognizeSpeechInFile** *(recognizeSpeechInFile)* - TDLib function
///
/// Recognizes speech in an audio file and returns the recognized text; for Telegram Premium users only, unless a speech recognition trial is available;. must not be used in secret chats. The file must be in OGG format with the Opus codec and must have a size of up to 1 MB.
///
/// * [audioFile]: The audio file.
/// * [recognitionId]: Unique identifier of the speech recognition, which will be used in updateSpeechRecognitionInFile to send partially recognized text; pass 0 if partial results aren't needed.
///
/// [Text] is returned on completion.
final class RecognizeSpeechInFile extends TdFunction {
  /// **RecognizeSpeechInFile** *(recognizeSpeechInFile)* - TDLib function
  ///
  /// Recognizes speech in an audio file and returns the recognized text; for Telegram Premium users only, unless a speech recognition trial is available;. must not be used in secret chats. The file must be in OGG format with the Opus codec and must have a size of up to 1 MB.
  ///
  /// * [audioFile]: The audio file.
  /// * [recognitionId]: Unique identifier of the speech recognition, which will be used in updateSpeechRecognitionInFile to send partially recognized text; pass 0 if partial results aren't needed.
  ///
  /// [Text] is returned on completion.
  const RecognizeSpeechInFile({
    required this.audioFile,
    required this.recognitionId,
  });

  /// The audio file
  final InputFile audioFile;

  /// Unique identifier of the speech recognition, which will be used in updateSpeechRecognitionInFile to send partially recognized text; pass 0 if partial results aren't needed
  final int recognitionId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "audio_file": audioFile.toJson(),
      "recognition_id": recognitionId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [audio_file]: The audio file
  /// * [recognition_id]: Unique identifier of the speech recognition, which will be used in updateSpeechRecognitionInFile to send partially recognized text; pass 0 if partial results aren't needed
  RecognizeSpeechInFile copyWith({
    InputFile? audioFile,
    int? recognitionId,
  }) =>
      RecognizeSpeechInFile(
        audioFile: audioFile ?? this.audioFile,
        recognitionId: recognitionId ?? this.recognitionId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'recognizeSpeechInFile';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
