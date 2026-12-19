part of '../tdapi.dart';

/// **WidgetPublicData** *(widgetPublicData)* - basic class
///
/// Contains public data of a widget.
///
/// * [data]: Public data of the widget.
/// * [pollPeriod]: The number of seconds after which the public data can be polled again.
final class WidgetPublicData extends TdObject {
  /// **WidgetPublicData** *(widgetPublicData)* - basic class
  ///
  /// Contains public data of a widget.
  ///
  /// * [data]: Public data of the widget.
  /// * [pollPeriod]: The number of seconds after which the public data can be polled again.
  const WidgetPublicData({
    required this.data,
    required this.pollPeriod,
    this.extra,
    this.clientId,
  });

  /// Public data of the widget
  final String data;

  /// The number of seconds after which the public data can be polled again
  final int pollPeriod;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory WidgetPublicData.fromJson(Map<String, dynamic> json) =>
      WidgetPublicData(
        data: json['data'],
        pollPeriod: json['poll_period'],
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "data": data,
      "poll_period": pollPeriod,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [data]: Public data of the widget
  /// * [poll_period]: The number of seconds after which the public data can be polled again
  WidgetPublicData copyWith({
    String? data,
    int? pollPeriod,
    dynamic extra,
    int? clientId,
  }) =>
      WidgetPublicData(
        data: data ?? this.data,
        pollPeriod: pollPeriod ?? this.pollPeriod,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'widgetPublicData';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
