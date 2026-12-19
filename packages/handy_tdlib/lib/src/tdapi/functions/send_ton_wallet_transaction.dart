part of '../tdapi.dart';

/// **SendTonWalletTransaction** *(sendTonWalletTransaction)* - TDLib function
///
/// Sends a transaction signed by the application from the TON wallet of the current user without adding a message about it to any chat;. can be used only if getOption("can_use_ton_wallet"). Use the method to send transactions described by GiftOnChainSaleTransaction, giftOnChainPurchaseOfferTransaction,. tonWalletStakingTransaction, and upgradedGiftDepositInfo objects.
///
/// * [regularTransactionData]: Serialized signed data for a regular transaction.
/// * [gaslessTransactionData]: Serialized signed data for a gasless transaction; pass an empty string to force a regular transaction.
///
/// [TonWalletTransferResult] is returned on completion.
final class SendTonWalletTransaction extends TdFunction {
  /// **SendTonWalletTransaction** *(sendTonWalletTransaction)* - TDLib function
  ///
  /// Sends a transaction signed by the application from the TON wallet of the current user without adding a message about it to any chat;. can be used only if getOption("can_use_ton_wallet"). Use the method to send transactions described by GiftOnChainSaleTransaction, giftOnChainPurchaseOfferTransaction,. tonWalletStakingTransaction, and upgradedGiftDepositInfo objects.
  ///
  /// * [regularTransactionData]: Serialized signed data for a regular transaction.
  /// * [gaslessTransactionData]: Serialized signed data for a gasless transaction; pass an empty string to force a regular transaction.
  ///
  /// [TonWalletTransferResult] is returned on completion.
  const SendTonWalletTransaction({
    required this.regularTransactionData,
    required this.gaslessTransactionData,
  });

  /// Serialized signed data for a regular transaction
  final String regularTransactionData;

  /// Serialized signed data for a gasless transaction; pass an empty string to force a regular transaction
  final String gaslessTransactionData;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "regular_transaction_data": regularTransactionData,
      "gasless_transaction_data": gaslessTransactionData,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [regular_transaction_data]: Serialized signed data for a regular transaction
  /// * [gasless_transaction_data]: Serialized signed data for a gasless transaction; pass an empty string to force a regular transaction
  SendTonWalletTransaction copyWith({
    String? regularTransactionData,
    String? gaslessTransactionData,
  }) =>
      SendTonWalletTransaction(
        regularTransactionData:
            regularTransactionData ?? this.regularTransactionData,
        gaslessTransactionData:
            gaslessTransactionData ?? this.gaslessTransactionData,
      );

  /// TDLib object type
  static const String defaultObjectId = 'sendTonWalletTransaction';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
