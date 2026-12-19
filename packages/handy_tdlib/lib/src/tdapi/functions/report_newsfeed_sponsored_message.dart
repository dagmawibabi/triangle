part of '../tdapi.dart';

/// **ReportNewsfeedSponsoredMessage** *(reportNewsfeedSponsoredMessage)* - TDLib function
///
/// Reports a sponsored message from the newsfeed to Telegram moderators.
///
/// * [messageId]: Identifier of the sponsored message.
/// * [optionId]: Option identifier chosen by the user; leave empty for the initial request.
///
/// [ReportSponsoredResult] is returned on completion.
final class ReportNewsfeedSponsoredMessage extends TdFunction {
  /// **ReportNewsfeedSponsoredMessage** *(reportNewsfeedSponsoredMessage)* - TDLib function
  ///
  /// Reports a sponsored message from the newsfeed to Telegram moderators.
  ///
  /// * [messageId]: Identifier of the sponsored message.
  /// * [optionId]: Option identifier chosen by the user; leave empty for the initial request.
  ///
  /// [ReportSponsoredResult] is returned on completion.
  const ReportNewsfeedSponsoredMessage({
    required this.messageId,
    required this.optionId,
  });

  /// Identifier of the sponsored message
  final int messageId;

  /// Option identifier chosen by the user; leave empty for the initial request
  final String optionId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "message_id": messageId,
      "option_id": optionId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [message_id]: Identifier of the sponsored message
  /// * [option_id]: Option identifier chosen by the user; leave empty for the initial request
  ReportNewsfeedSponsoredMessage copyWith({
    int? messageId,
    String? optionId,
  }) =>
      ReportNewsfeedSponsoredMessage(
        messageId: messageId ?? this.messageId,
        optionId: optionId ?? this.optionId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'reportNewsfeedSponsoredMessage';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
