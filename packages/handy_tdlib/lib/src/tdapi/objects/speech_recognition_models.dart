part of '../tdapi.dart';

/// **SpeechRecognitionModels** *(speechRecognitionModels)* - basic class
///
/// Contains models for on-device speech recognition.
///
/// * [models]: The list of models for speech recognition.
/// * [languageDetectionModel]: The file with the model for speech language detection; may be null if none *(optional)*.
/// * [voiceActivityDetectionModel]: The file with the model for voice activity detection; may be null if none *(optional)*.
final class SpeechRecognitionModels extends TdObject {
  /// **SpeechRecognitionModels** *(speechRecognitionModels)* - basic class
  ///
  /// Contains models for on-device speech recognition.
  ///
  /// * [models]: The list of models for speech recognition.
  /// * [languageDetectionModel]: The file with the model for speech language detection; may be null if none *(optional)*.
  /// * [voiceActivityDetectionModel]: The file with the model for voice activity detection; may be null if none *(optional)*.
  const SpeechRecognitionModels({
    required this.models,
    this.languageDetectionModel,
    this.voiceActivityDetectionModel,
    this.extra,
    this.clientId,
  });

  /// The list of models for speech recognition
  final List<SpeechRecognitionModel> models;

  /// The file with the model for speech language detection; may be null if none
  final Document? languageDetectionModel;

  /// The file with the model for voice activity detection; may be null if none
  final Document? voiceActivityDetectionModel;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory SpeechRecognitionModels.fromJson(Map<String, dynamic> json) =>
      SpeechRecognitionModels(
        models: List<SpeechRecognitionModel>.from((json['models'] ?? [])
            .map((item) => SpeechRecognitionModel.fromJson(item))
            .toList()),
        languageDetectionModel: json['language_detection_model'] == null
            ? null
            : Document.fromJson(json['language_detection_model']),
        voiceActivityDetectionModel:
            json['voice_activity_detection_model'] == null
                ? null
                : Document.fromJson(json['voice_activity_detection_model']),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "models": models.map((i) => i.toJson()).toList(),
      "language_detection_model": languageDetectionModel?.toJson(),
      "voice_activity_detection_model": voiceActivityDetectionModel?.toJson(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [models]: The list of models for speech recognition
  /// * [language_detection_model]: The file with the model for speech language detection; may be null if none
  /// * [voice_activity_detection_model]: The file with the model for voice activity detection; may be null if none
  SpeechRecognitionModels copyWith({
    List<SpeechRecognitionModel>? models,
    Document? languageDetectionModel,
    Document? voiceActivityDetectionModel,
    dynamic extra,
    int? clientId,
  }) =>
      SpeechRecognitionModels(
        models: models ?? this.models,
        languageDetectionModel:
            languageDetectionModel ?? this.languageDetectionModel,
        voiceActivityDetectionModel:
            voiceActivityDetectionModel ?? this.voiceActivityDetectionModel,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'speechRecognitionModels';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
