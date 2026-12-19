part of '../tdapi.dart';

/// **TonWalletMessage** *(tonWalletMessage)* - basic class
///
/// Describes an internal message that must be sent from the TON wallet of the current user. The message must be signed and sent without any changes.
///
/// * [destinationAddress]: Address on the TON blockchain to which the message must be sent.
/// * [gramAmount]: The amount that must be attached to the message, in the smallest units of TON Grams; already includes all the required amounts.
/// * [sendMode]: Send mode of the message.
/// * [body]: Body of the message.
/// * [initialState]: Initial state of the smart contract that must be deployed with the message; may be null if none *(optional)*.
final class TonWalletMessage extends TdObject {
  /// **TonWalletMessage** *(tonWalletMessage)* - basic class
  ///
  /// Describes an internal message that must be sent from the TON wallet of the current user. The message must be signed and sent without any changes.
  ///
  /// * [destinationAddress]: Address on the TON blockchain to which the message must be sent.
  /// * [gramAmount]: The amount that must be attached to the message, in the smallest units of TON Grams; already includes all the required amounts.
  /// * [sendMode]: Send mode of the message.
  /// * [body]: Body of the message.
  /// * [initialState]: Initial state of the smart contract that must be deployed with the message; may be null if none *(optional)*.
  const TonWalletMessage({
    required this.destinationAddress,
    required this.gramAmount,
    required this.sendMode,
    required this.body,
    this.initialState,
  });

  /// Address on the TON blockchain to which the message must be sent
  final String destinationAddress;

  /// The amount that must be attached to the message, in the smallest units of TON Grams; already includes all the required amounts
  final int gramAmount;

  /// Send mode of the message
  final int sendMode;

  /// Body of the message
  final String body;

  /// Initial state of the smart contract that must be deployed with the message; may be null if none
  final TonSmartContractInitialState? initialState;

  /// Parse from a json
  factory TonWalletMessage.fromJson(Map<String, dynamic> json) =>
      TonWalletMessage(
        destinationAddress: json['destination_address'],
        gramAmount: json['gram_amount'] is int
            ? json['gram_amount']
            : int.parse(json['gram_amount']),
        sendMode: json['send_mode'],
        body: json['body'],
        initialState: json['initial_state'] == null
            ? null
            : TonSmartContractInitialState.fromJson(json['initial_state']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "destination_address": destinationAddress,
      "gram_amount": gramAmount,
      "send_mode": sendMode,
      "body": body,
      "initial_state": initialState?.toJson(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [destination_address]: Address on the TON blockchain to which the message must be sent
  /// * [gram_amount]: The amount that must be attached to the message, in the smallest units of TON Grams; already includes all the required amounts
  /// * [send_mode]: Send mode of the message
  /// * [body]: Body of the message
  /// * [initial_state]: Initial state of the smart contract that must be deployed with the message; may be null if none
  TonWalletMessage copyWith({
    String? destinationAddress,
    int? gramAmount,
    int? sendMode,
    String? body,
    TonSmartContractInitialState? initialState,
  }) =>
      TonWalletMessage(
        destinationAddress: destinationAddress ?? this.destinationAddress,
        gramAmount: gramAmount ?? this.gramAmount,
        sendMode: sendMode ?? this.sendMode,
        body: body ?? this.body,
        initialState: initialState ?? this.initialState,
      );

  /// TDLib object type
  static const String defaultObjectId = 'tonWalletMessage';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
