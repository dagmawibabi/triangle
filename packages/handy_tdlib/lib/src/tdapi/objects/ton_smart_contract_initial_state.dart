part of '../tdapi.dart';

/// **TonSmartContractInitialState** *(tonSmartContractInitialState)* - basic class
///
/// Describes initial state of a smart contract on the TON blockchain.
///
/// * [code]: Code of the smart contract.
/// * [data]: Initial data of the smart contract.
final class TonSmartContractInitialState extends TdObject {
  /// **TonSmartContractInitialState** *(tonSmartContractInitialState)* - basic class
  ///
  /// Describes initial state of a smart contract on the TON blockchain.
  ///
  /// * [code]: Code of the smart contract.
  /// * [data]: Initial data of the smart contract.
  const TonSmartContractInitialState({
    required this.code,
    required this.data,
  });

  /// Code of the smart contract
  final String code;

  /// Initial data of the smart contract
  final String data;

  /// Parse from a json
  factory TonSmartContractInitialState.fromJson(Map<String, dynamic> json) =>
      TonSmartContractInitialState(
        code: json['code'],
        data: json['data'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "code": code,
      "data": data,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [code]: Code of the smart contract
  /// * [data]: Initial data of the smart contract
  TonSmartContractInitialState copyWith({
    String? code,
    String? data,
  }) =>
      TonSmartContractInitialState(
        code: code ?? this.code,
        data: data ?? this.data,
      );

  /// TDLib object type
  static const String defaultObjectId = 'tonSmartContractInitialState';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
