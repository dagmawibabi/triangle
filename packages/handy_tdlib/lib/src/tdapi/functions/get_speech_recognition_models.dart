part of '../tdapi.dart';

/// **GetSpeechRecognitionModels** *(getSpeechRecognitionModels)* - TDLib function
///
/// Returns the newest models for on-device speech recognition supported by the given version of the speech recognition library,. including models for speech language and voice activity detection. If the request fails or no models are returned, then built-in models or recognizeSpeech. must be used instead. The method is supposed to be called after an application update, before the first on-device speech recognition, and from application settings.. On-device speech recognition can be used only if getOption("can_recognize_speech") is true.
///
/// * [version]: Version of the speech recognition library built into the application; must be positive.
///
/// [SpeechRecognitionModels] is returned on completion.
final class GetSpeechRecognitionModels extends TdFunction {
  /// **GetSpeechRecognitionModels** *(getSpeechRecognitionModels)* - TDLib function
  ///
  /// Returns the newest models for on-device speech recognition supported by the given version of the speech recognition library,. including models for speech language and voice activity detection. If the request fails or no models are returned, then built-in models or recognizeSpeech. must be used instead. The method is supposed to be called after an application update, before the first on-device speech recognition, and from application settings.. On-device speech recognition can be used only if getOption("can_recognize_speech") is true.
  ///
  /// * [version]: Version of the speech recognition library built into the application; must be positive.
  ///
  /// [SpeechRecognitionModels] is returned on completion.
  const GetSpeechRecognitionModels({
    required this.version,
  });

  /// Version of the speech recognition library built into the application; must be positive
  final int version;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "version": version,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [version]: Version of the speech recognition library built into the application; must be positive
  GetSpeechRecognitionModels copyWith({
    int? version,
  }) =>
      GetSpeechRecognitionModels(
        version: version ?? this.version,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getSpeechRecognitionModels';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
