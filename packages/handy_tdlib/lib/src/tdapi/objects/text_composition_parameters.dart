part of '../tdapi.dart';

/// **TextCompositionParameters** *(textCompositionParameters)* - basic class
///
/// Describes parameters of text composition with AI.
///
/// * [translateToLanguageCode]: Language code to which the text will be translated; may be empty if none. See translateText.to_language_code for the list of supported values.
/// * [styleName]: Name of the style of the resulting text; may be empty if none. Handle updateTextCompositionStyles to get the list of supported styles.
/// * [addEmojis]: True, if emoji will be added to the text.
/// * [fixText]: True, if the text will be fixed in the same way as by fixTextWithAi.
final class TextCompositionParameters extends TdObject {
  /// **TextCompositionParameters** *(textCompositionParameters)* - basic class
  ///
  /// Describes parameters of text composition with AI.
  ///
  /// * [translateToLanguageCode]: Language code to which the text will be translated; may be empty if none. See translateText.to_language_code for the list of supported values.
  /// * [styleName]: Name of the style of the resulting text; may be empty if none. Handle updateTextCompositionStyles to get the list of supported styles.
  /// * [addEmojis]: True, if emoji will be added to the text.
  /// * [fixText]: True, if the text will be fixed in the same way as by fixTextWithAi.
  const TextCompositionParameters({
    required this.translateToLanguageCode,
    required this.styleName,
    required this.addEmojis,
    required this.fixText,
  });

  /// Language code to which the text will be translated; may be empty if none. See translateText.to_language_code for the list of supported values
  final String translateToLanguageCode;

  /// Name of the style of the resulting text; may be empty if none. Handle updateTextCompositionStyles to get the list of supported styles
  final String styleName;

  /// True, if emoji will be added to the text
  final bool addEmojis;

  /// True, if the text will be fixed in the same way as by fixTextWithAi
  final bool fixText;

  /// Parse from a json
  factory TextCompositionParameters.fromJson(Map<String, dynamic> json) =>
      TextCompositionParameters(
        translateToLanguageCode: json['translate_to_language_code'],
        styleName: json['style_name'],
        addEmojis: json['add_emojis'],
        fixText: json['fix_text'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "translate_to_language_code": translateToLanguageCode,
      "style_name": styleName,
      "add_emojis": addEmojis,
      "fix_text": fixText,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [translate_to_language_code]: Language code to which the text will be translated; may be empty if none. See translateText.to_language_code for the list of supported values
  /// * [style_name]: Name of the style of the resulting text; may be empty if none. Handle updateTextCompositionStyles to get the list of supported styles
  /// * [add_emojis]: True, if emoji will be added to the text
  /// * [fix_text]: True, if the text will be fixed in the same way as by fixTextWithAi
  TextCompositionParameters copyWith({
    String? translateToLanguageCode,
    String? styleName,
    bool? addEmojis,
    bool? fixText,
  }) =>
      TextCompositionParameters(
        translateToLanguageCode:
            translateToLanguageCode ?? this.translateToLanguageCode,
        styleName: styleName ?? this.styleName,
        addEmojis: addEmojis ?? this.addEmojis,
        fixText: fixText ?? this.fixText,
      );

  /// TDLib object type
  static const String defaultObjectId = 'textCompositionParameters';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
