part of '../tdapi.dart';

/// **SpeechRecognitionLanguages** *(speechRecognitionLanguages)* - basic class
///
/// Contains a list of probable languages of speech.
///
/// * [languageCodes]: IETF language tags of the languages in descending order of their probability; for example, "en-US".
final class SpeechRecognitionLanguages extends TdObject {
  /// **SpeechRecognitionLanguages** *(speechRecognitionLanguages)* - basic class
  ///
  /// Contains a list of probable languages of speech.
  ///
  /// * [languageCodes]: IETF language tags of the languages in descending order of their probability; for example, "en-US".
  const SpeechRecognitionLanguages({
    required this.languageCodes,
    this.extra,
    this.clientId,
  });

  /// IETF language tags of the languages in descending order of their probability; for example, "en-US"
  final List<String> languageCodes;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory SpeechRecognitionLanguages.fromJson(Map<String, dynamic> json) =>
      SpeechRecognitionLanguages(
        languageCodes: List<String>.from(
            (json['language_codes'] ?? []).map((item) => item).toList()),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "language_codes": languageCodes.map((i) => i).toList(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [language_codes]: IETF language tags of the languages in descending order of their probability; for example, "en-US"
  SpeechRecognitionLanguages copyWith({
    List<String>? languageCodes,
    dynamic extra,
    int? clientId,
  }) =>
      SpeechRecognitionLanguages(
        languageCodes: languageCodes ?? this.languageCodes,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'speechRecognitionLanguages';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
