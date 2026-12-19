part of '../tdapi.dart';

/// **SetChatTextCompositionParameters** *(setChatTextCompositionParameters)* - TDLib function
///
/// Changes default parameters for text composition with AI in a chat; not supported in secret chats.
///
/// * [chatId]: Chat identifier.
/// * [textCompositionParameters]: New default parameters; pass null to reset them *(optional)*.
///
/// [Ok] is returned on completion.
final class SetChatTextCompositionParameters extends TdFunction {
  /// **SetChatTextCompositionParameters** *(setChatTextCompositionParameters)* - TDLib function
  ///
  /// Changes default parameters for text composition with AI in a chat; not supported in secret chats.
  ///
  /// * [chatId]: Chat identifier.
  /// * [textCompositionParameters]: New default parameters; pass null to reset them *(optional)*.
  ///
  /// [Ok] is returned on completion.
  const SetChatTextCompositionParameters({
    required this.chatId,
    this.textCompositionParameters,
  });

  /// Chat identifier
  final int chatId;

  /// New default parameters; pass null to reset them
  final TextCompositionParameters? textCompositionParameters;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_id": chatId,
      "text_composition_parameters": textCompositionParameters?.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_id]: Chat identifier
  /// * [text_composition_parameters]: New default parameters; pass null to reset them
  SetChatTextCompositionParameters copyWith({
    int? chatId,
    TextCompositionParameters? textCompositionParameters,
  }) =>
      SetChatTextCompositionParameters(
        chatId: chatId ?? this.chatId,
        textCompositionParameters:
            textCompositionParameters ?? this.textCompositionParameters,
      );

  /// TDLib object type
  static const String defaultObjectId = 'setChatTextCompositionParameters';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
