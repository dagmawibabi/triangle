part of '../tdapi.dart';

/// **SpeechRecognitionModel** *(speechRecognitionModel)* - basic class
///
/// Describes a model for on-device speech recognition.
///
/// * [document]: The file with the model.
/// * [languageCodes]: IETF language tags of the languages supported by the model.
/// * [version]: The minimum version of the speech recognition library that supports the model.
final class SpeechRecognitionModel extends TdObject {
  /// **SpeechRecognitionModel** *(speechRecognitionModel)* - basic class
  ///
  /// Describes a model for on-device speech recognition.
  ///
  /// * [document]: The file with the model.
  /// * [languageCodes]: IETF language tags of the languages supported by the model.
  /// * [version]: The minimum version of the speech recognition library that supports the model.
  const SpeechRecognitionModel({
    required this.document,
    required this.languageCodes,
    required this.version,
  });

  /// The file with the model
  final Document document;

  /// IETF language tags of the languages supported by the model
  final List<String> languageCodes;

  /// The minimum version of the speech recognition library that supports the model
  final int version;

  /// Parse from a json
  factory SpeechRecognitionModel.fromJson(Map<String, dynamic> json) =>
      SpeechRecognitionModel(
        document: Document.fromJson(json['document']),
        languageCodes: List<String>.from(
            (json['language_codes'] ?? []).map((item) => item).toList()),
        version: json['version'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "document": document.toJson(),
      "language_codes": languageCodes.map((i) => i).toList(),
      "version": version,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [document]: The file with the model
  /// * [language_codes]: IETF language tags of the languages supported by the model
  /// * [version]: The minimum version of the speech recognition library that supports the model
  SpeechRecognitionModel copyWith({
    Document? document,
    List<String>? languageCodes,
    int? version,
  }) =>
      SpeechRecognitionModel(
        document: document ?? this.document,
        languageCodes: languageCodes ?? this.languageCodes,
        version: version ?? this.version,
      );

  /// TDLib object type
  static const String defaultObjectId = 'speechRecognitionModel';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
