part of '../tdapi.dart';

/// **EditBotProfileWidgetData** *(editBotProfileWidgetData)* - TDLib function
///
/// Edits public data of the profile widget of the bot; for bots only.
///
/// * [publicData]: New public data of the widget.
/// * [cacheTime]: Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default.
///
/// [Ok] is returned on completion.
final class EditBotProfileWidgetData extends TdFunction {
  /// **EditBotProfileWidgetData** *(editBotProfileWidgetData)* - TDLib function
  ///
  /// Edits public data of the profile widget of the bot; for bots only.
  ///
  /// * [publicData]: New public data of the widget.
  /// * [cacheTime]: Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default.
  ///
  /// [Ok] is returned on completion.
  const EditBotProfileWidgetData({
    required this.publicData,
    required this.cacheTime,
  });

  /// New public data of the widget
  final String publicData;

  /// Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default
  final int cacheTime;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "public_data": publicData,
      "cache_time": cacheTime,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [public_data]: New public data of the widget
  /// * [cache_time]: Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default
  EditBotProfileWidgetData copyWith({
    String? publicData,
    int? cacheTime,
  }) =>
      EditBotProfileWidgetData(
        publicData: publicData ?? this.publicData,
        cacheTime: cacheTime ?? this.cacheTime,
      );

  /// TDLib object type
  static const String defaultObjectId = 'editBotProfileWidgetData';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
