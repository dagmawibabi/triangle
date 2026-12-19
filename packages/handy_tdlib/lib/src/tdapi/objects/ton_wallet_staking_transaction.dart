part of '../tdapi.dart';

/// **TonWalletStakingTransaction** *(tonWalletStakingTransaction)* - basic class
///
/// Describes a staking transaction that must be sent from the TON wallet of the current user.. The transaction must be signed with the default send mode for regular transfers and sent using sendTonWalletTransaction.
///
/// * [destinationAddress]: Address on the TON blockchain to which the message must be sent.
/// * [gramAmount]: The amount that must be attached to the message, in the smallest units of TON Grams; must be used without any changes.
/// * [body]: Body of the message.
final class TonWalletStakingTransaction extends TdObject {
  /// **TonWalletStakingTransaction** *(tonWalletStakingTransaction)* - basic class
  ///
  /// Describes a staking transaction that must be sent from the TON wallet of the current user.. The transaction must be signed with the default send mode for regular transfers and sent using sendTonWalletTransaction.
  ///
  /// * [destinationAddress]: Address on the TON blockchain to which the message must be sent.
  /// * [gramAmount]: The amount that must be attached to the message, in the smallest units of TON Grams; must be used without any changes.
  /// * [body]: Body of the message.
  const TonWalletStakingTransaction({
    required this.destinationAddress,
    required this.gramAmount,
    required this.body,
    this.extra,
    this.clientId,
  });

  /// Address on the TON blockchain to which the message must be sent
  final String destinationAddress;

  /// The amount that must be attached to the message, in the smallest units of TON Grams; must be used without any changes
  final int gramAmount;

  /// Body of the message
  final String body;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory TonWalletStakingTransaction.fromJson(Map<String, dynamic> json) =>
      TonWalletStakingTransaction(
        destinationAddress: json['destination_address'],
        gramAmount: json['gram_amount'] is int
            ? json['gram_amount']
            : int.parse(json['gram_amount']),
        body: json['body'],
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "destination_address": destinationAddress,
      "gram_amount": gramAmount,
      "body": body,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [destination_address]: Address on the TON blockchain to which the message must be sent
  /// * [gram_amount]: The amount that must be attached to the message, in the smallest units of TON Grams; must be used without any changes
  /// * [body]: Body of the message
  TonWalletStakingTransaction copyWith({
    String? destinationAddress,
    int? gramAmount,
    String? body,
    dynamic extra,
    int? clientId,
  }) =>
      TonWalletStakingTransaction(
        destinationAddress: destinationAddress ?? this.destinationAddress,
        gramAmount: gramAmount ?? this.gramAmount,
        body: body ?? this.body,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'tonWalletStakingTransaction';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
