part of '../tdapi.dart';

/// **CallPacketRecoveryModel** *(callPacketRecoveryModel)* - basic class
///
/// Describes a model for recovery of lost packets in calls.
///
/// * [version]: Version of the model.
/// * [model]: File with the model.
final class CallPacketRecoveryModel extends TdObject {
  /// **CallPacketRecoveryModel** *(callPacketRecoveryModel)* - basic class
  ///
  /// Describes a model for recovery of lost packets in calls.
  ///
  /// * [version]: Version of the model.
  /// * [model]: File with the model.
  const CallPacketRecoveryModel({
    required this.version,
    required this.model,
    this.extra,
    this.clientId,
  });

  /// Version of the model
  final int version;

  /// File with the model
  final Document model;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory CallPacketRecoveryModel.fromJson(Map<String, dynamic> json) =>
      CallPacketRecoveryModel(
        version: json['version'],
        model: Document.fromJson(json['model']),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "version": version,
      "model": model.toJson(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [version]: Version of the model
  /// * [model]: File with the model
  CallPacketRecoveryModel copyWith({
    int? version,
    Document? model,
    dynamic extra,
    int? clientId,
  }) =>
      CallPacketRecoveryModel(
        version: version ?? this.version,
        model: model ?? this.model,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'callPacketRecoveryModel';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
