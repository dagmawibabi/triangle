part of '../tdapi.dart';

/// **ClickNewsfeedSponsoredMessage** *(clickNewsfeedSponsoredMessage)* - TDLib function
///
/// Informs TDLib that the user opened the sponsored chat from a sponsored message in the newsfeed via the button, the name, the chat photo,. a mention in the sponsored message text, or the media in the sponsored message.
///
/// * [messageId]: Identifier of the sponsored message.
/// * [isMediaClick]: Pass true if the media was clicked in the sponsored message.
/// * [fromFullscreen]: Pass true if the user expanded the video from the sponsored message fullscreen before the click.
///
/// [Ok] is returned on completion.
final class ClickNewsfeedSponsoredMessage extends TdFunction {
  /// **ClickNewsfeedSponsoredMessage** *(clickNewsfeedSponsoredMessage)* - TDLib function
  ///
  /// Informs TDLib that the user opened the sponsored chat from a sponsored message in the newsfeed via the button, the name, the chat photo,. a mention in the sponsored message text, or the media in the sponsored message.
  ///
  /// * [messageId]: Identifier of the sponsored message.
  /// * [isMediaClick]: Pass true if the media was clicked in the sponsored message.
  /// * [fromFullscreen]: Pass true if the user expanded the video from the sponsored message fullscreen before the click.
  ///
  /// [Ok] is returned on completion.
  const ClickNewsfeedSponsoredMessage({
    required this.messageId,
    required this.isMediaClick,
    required this.fromFullscreen,
  });

  /// Identifier of the sponsored message
  final int messageId;

  /// Pass true if the media was clicked in the sponsored message
  final bool isMediaClick;

  /// Pass true if the user expanded the video from the sponsored message fullscreen before the click
  final bool fromFullscreen;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "message_id": messageId,
      "is_media_click": isMediaClick,
      "from_fullscreen": fromFullscreen,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [message_id]: Identifier of the sponsored message
  /// * [is_media_click]: Pass true if the media was clicked in the sponsored message
  /// * [from_fullscreen]: Pass true if the user expanded the video from the sponsored message fullscreen before the click
  ClickNewsfeedSponsoredMessage copyWith({
    int? messageId,
    bool? isMediaClick,
    bool? fromFullscreen,
  }) =>
      ClickNewsfeedSponsoredMessage(
        messageId: messageId ?? this.messageId,
        isMediaClick: isMediaClick ?? this.isMediaClick,
        fromFullscreen: fromFullscreen ?? this.fromFullscreen,
      );

  /// TDLib object type
  static const String defaultObjectId = 'clickNewsfeedSponsoredMessage';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
