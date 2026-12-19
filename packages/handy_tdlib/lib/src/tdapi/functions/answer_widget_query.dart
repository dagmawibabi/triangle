part of '../tdapi.dart';

/// **AnswerWidgetQuery** *(answerWidgetQuery)* - TDLib function
///
/// Sets the result of a widget query; for bots only.
///
/// * [widgetQueryId]: Identifier of the widget query.
/// * [data]: Data to be returned to the widget.
///
/// [Ok] is returned on completion.
final class AnswerWidgetQuery extends TdFunction {
  /// **AnswerWidgetQuery** *(answerWidgetQuery)* - TDLib function
  ///
  /// Sets the result of a widget query; for bots only.
  ///
  /// * [widgetQueryId]: Identifier of the widget query.
  /// * [data]: Data to be returned to the widget.
  ///
  /// [Ok] is returned on completion.
  const AnswerWidgetQuery({
    required this.widgetQueryId,
    required this.data,
  });

  /// Identifier of the widget query
  final int widgetQueryId;

  /// Data to be returned to the widget
  final String data;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "widget_query_id": widgetQueryId,
      "data": data,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [widget_query_id]: Identifier of the widget query
  /// * [data]: Data to be returned to the widget
  AnswerWidgetQuery copyWith({
    int? widgetQueryId,
    String? data,
  }) =>
      AnswerWidgetQuery(
        widgetQueryId: widgetQueryId ?? this.widgetQueryId,
        data: data ?? this.data,
      );

  /// TDLib object type
  static const String defaultObjectId = 'answerWidgetQuery';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
