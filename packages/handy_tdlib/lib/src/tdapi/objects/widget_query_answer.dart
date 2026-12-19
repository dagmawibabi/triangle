part of '../tdapi.dart';

/// **WidgetQueryAnswer** *(widgetQueryAnswer)* - basic class
///
/// Contains an answer to a widget query.
///
/// * [data]: Data returned by the bot.
final class WidgetQueryAnswer extends TdObject {
  /// **WidgetQueryAnswer** *(widgetQueryAnswer)* - basic class
  ///
  /// Contains an answer to a widget query.
  ///
  /// * [data]: Data returned by the bot.
  const WidgetQueryAnswer({
    required this.data,
    this.extra,
    this.clientId,
  });

  /// Data returned by the bot
  final String data;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory WidgetQueryAnswer.fromJson(Map<String, dynamic> json) =>
      WidgetQueryAnswer(
        data: json['data'],
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "data": data,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [data]: Data returned by the bot
  WidgetQueryAnswer copyWith({
    String? data,
    dynamic extra,
    int? clientId,
  }) =>
      WidgetQueryAnswer(
        data: data ?? this.data,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'widgetQueryAnswer';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
