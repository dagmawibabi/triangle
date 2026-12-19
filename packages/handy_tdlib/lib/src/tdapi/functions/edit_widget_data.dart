part of '../tdapi.dart';

/// **EditWidgetData** *(editWidgetData)* - TDLib function
///
/// Edits public data of a shared widget created by the bot; for bots only.
///
/// * [widgetId]: Identifier of the shared widget.
/// * [publicData]: New public data of the widget.
/// * [cacheTime]: Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default.
///
/// [Ok] is returned on completion.
final class EditWidgetData extends TdFunction {
  /// **EditWidgetData** *(editWidgetData)* - TDLib function
  ///
  /// Edits public data of a shared widget created by the bot; for bots only.
  ///
  /// * [widgetId]: Identifier of the shared widget.
  /// * [publicData]: New public data of the widget.
  /// * [cacheTime]: Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default.
  ///
  /// [Ok] is returned on completion.
  const EditWidgetData({
    required this.widgetId,
    required this.publicData,
    required this.cacheTime,
  });

  /// Identifier of the shared widget
  final int widgetId;

  /// New public data of the widget
  final String publicData;

  /// Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default
  final int cacheTime;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "widget_id": widgetId,
      "public_data": publicData,
      "cache_time": cacheTime,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [widget_id]: Identifier of the shared widget
  /// * [public_data]: New public data of the widget
  /// * [cache_time]: Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default
  EditWidgetData copyWith({
    int? widgetId,
    String? publicData,
    int? cacheTime,
  }) =>
      EditWidgetData(
        widgetId: widgetId ?? this.widgetId,
        publicData: publicData ?? this.publicData,
        cacheTime: cacheTime ?? this.cacheTime,
      );

  /// TDLib object type
  static const String defaultObjectId = 'editWidgetData';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
