part of '../tdapi.dart';

/// **GetCallPacketRecoveryModel** *(getCallPacketRecoveryModel)* - TDLib function
///
/// Returns a model for recovery of lost packets in calls.
///
/// * [version]: Version of the model supported by the application; currently, 1 can be passed.
///
/// [CallPacketRecoveryModel] is returned on completion.
final class GetCallPacketRecoveryModel extends TdFunction {
  /// **GetCallPacketRecoveryModel** *(getCallPacketRecoveryModel)* - TDLib function
  ///
  /// Returns a model for recovery of lost packets in calls.
  ///
  /// * [version]: Version of the model supported by the application; currently, 1 can be passed.
  ///
  /// [CallPacketRecoveryModel] is returned on completion.
  const GetCallPacketRecoveryModel({
    required this.version,
  });

  /// Version of the model supported by the application; currently, 1 can be passed
  final int version;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "version": version,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [version]: Version of the model supported by the application; currently, 1 can be passed
  GetCallPacketRecoveryModel copyWith({
    int? version,
  }) =>
      GetCallPacketRecoveryModel(
        version: version ?? this.version,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getCallPacketRecoveryModel';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
