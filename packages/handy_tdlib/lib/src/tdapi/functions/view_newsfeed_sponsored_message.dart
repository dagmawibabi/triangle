part of '../tdapi.dart';

/// **ViewNewsfeedSponsoredMessage** *(viewNewsfeedSponsoredMessage)* - TDLib function
///
/// Informs TDLib that the user viewed a sponsored message from the newsfeed.
///
/// * [messageId]: Identifier of the sponsored message.
///
/// [Ok] is returned on completion.
final class ViewNewsfeedSponsoredMessage extends TdFunction {
  /// **ViewNewsfeedSponsoredMessage** *(viewNewsfeedSponsoredMessage)* - TDLib function
  ///
  /// Informs TDLib that the user viewed a sponsored message from the newsfeed.
  ///
  /// * [messageId]: Identifier of the sponsored message.
  ///
  /// [Ok] is returned on completion.
  const ViewNewsfeedSponsoredMessage({
    required this.messageId,
  });

  /// Identifier of the sponsored message
  final int messageId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "message_id": messageId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [message_id]: Identifier of the sponsored message
  ViewNewsfeedSponsoredMessage copyWith({
    int? messageId,
  }) =>
      ViewNewsfeedSponsoredMessage(
        messageId: messageId ?? this.messageId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'viewNewsfeedSponsoredMessage';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
