part of '../tdapi.dart';

/// **GiftOnChainPurchaseOfferTransaction** *(giftOnChainPurchaseOfferTransaction)* - basic class
///
/// Contains information about a transaction that must be sent from the TON wallet of the current user to send, accept, or cancel an on-chain gift purchase offer.. Use sendTonWalletTransaction with regular_transaction_data and gasless_transaction_data created from message and gasless_message respectively. to send the transaction. Successful sending of the transaction doesn't mean that the operation was completed;. the result of the operation must be checked in the corresponding messageUpgradedGiftOnChainPurchaseOffer message in the chat 777000.
///
/// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain.
/// * [expirationDate]: Point in time (Unix timestamp) when the offer will expire.
/// * [message]: The message that must be sent for a regular transfer.
/// * [gaslessMessage]: The message that must be sent for a gasless transfer; may be null if gasless transfer isn't available *(optional)*.
/// * [rentBudgetAmount]: The amount included in the message for rent of the offer smart contract, in the smallest units of TON Grams; 0 if none.
/// * [executionAllowanceAmount]: The amount included in the message for execution of the offer smart contract, in the smallest units of TON Grams; 0 if none.
/// * [forwardAmount]: The amount forwarded with the gift transfer on acceptance of the offer, in the smallest units of TON Grams; 0 if none.
/// * [fineAmount]: The expected fine for cancellation of the offer, in the smallest units of TON Grams; 0 if none.. The final fine will be known after the cancellation is executed on the TON blockchain.
final class GiftOnChainPurchaseOfferTransaction extends TdObject {
  /// **GiftOnChainPurchaseOfferTransaction** *(giftOnChainPurchaseOfferTransaction)* - basic class
  ///
  /// Contains information about a transaction that must be sent from the TON wallet of the current user to send, accept, or cancel an on-chain gift purchase offer.. Use sendTonWalletTransaction with regular_transaction_data and gasless_transaction_data created from message and gasless_message respectively. to send the transaction. Successful sending of the transaction doesn't mean that the operation was completed;. the result of the operation must be checked in the corresponding messageUpgradedGiftOnChainPurchaseOffer message in the chat 777000.
  ///
  /// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain.
  /// * [expirationDate]: Point in time (Unix timestamp) when the offer will expire.
  /// * [message]: The message that must be sent for a regular transfer.
  /// * [gaslessMessage]: The message that must be sent for a gasless transfer; may be null if gasless transfer isn't available *(optional)*.
  /// * [rentBudgetAmount]: The amount included in the message for rent of the offer smart contract, in the smallest units of TON Grams; 0 if none.
  /// * [executionAllowanceAmount]: The amount included in the message for execution of the offer smart contract, in the smallest units of TON Grams; 0 if none.
  /// * [forwardAmount]: The amount forwarded with the gift transfer on acceptance of the offer, in the smallest units of TON Grams; 0 if none.
  /// * [fineAmount]: The expected fine for cancellation of the offer, in the smallest units of TON Grams; 0 if none.. The final fine will be known after the cancellation is executed on the TON blockchain.
  const GiftOnChainPurchaseOfferTransaction({
    required this.offerAddress,
    required this.expirationDate,
    required this.message,
    this.gaslessMessage,
    required this.rentBudgetAmount,
    required this.executionAllowanceAmount,
    required this.forwardAmount,
    required this.fineAmount,
    this.extra,
    this.clientId,
  });

  /// Address of the smart contract of the offer on the TON blockchain
  final String offerAddress;

  /// Point in time (Unix timestamp) when the offer will expire
  final int expirationDate;

  /// The message that must be sent for a regular transfer
  final TonWalletMessage message;

  /// The message that must be sent for a gasless transfer; may be null if gasless transfer isn't available
  final TonWalletMessage? gaslessMessage;

  /// The amount included in the message for rent of the offer smart contract, in the smallest units of TON Grams; 0 if none
  final int rentBudgetAmount;

  /// The amount included in the message for execution of the offer smart contract, in the smallest units of TON Grams; 0 if none
  final int executionAllowanceAmount;

  /// The amount forwarded with the gift transfer on acceptance of the offer, in the smallest units of TON Grams; 0 if none
  final int forwardAmount;

  /// The expected fine for cancellation of the offer, in the smallest units of TON Grams; 0 if none.. The final fine will be known after the cancellation is executed on the TON blockchain
  final int fineAmount;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory GiftOnChainPurchaseOfferTransaction.fromJson(
          Map<String, dynamic> json) =>
      GiftOnChainPurchaseOfferTransaction(
        offerAddress: json['offer_address'],
        expirationDate: json['expiration_date'],
        message: TonWalletMessage.fromJson(json['message']),
        gaslessMessage: json['gasless_message'] == null
            ? null
            : TonWalletMessage.fromJson(json['gasless_message']),
        rentBudgetAmount: json['rent_budget_amount'] is int
            ? json['rent_budget_amount']
            : int.tryParse(json['rent_budget_amount'] ?? "") ?? 0,
        executionAllowanceAmount: json['execution_allowance_amount'] is int
            ? json['execution_allowance_amount']
            : int.tryParse(json['execution_allowance_amount'] ?? "") ?? 0,
        forwardAmount: json['forward_amount'] is int
            ? json['forward_amount']
            : int.tryParse(json['forward_amount'] ?? "") ?? 0,
        fineAmount: json['fine_amount'] is int
            ? json['fine_amount']
            : int.tryParse(json['fine_amount'] ?? "") ?? 0,
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "offer_address": offerAddress,
      "expiration_date": expirationDate,
      "message": message.toJson(),
      "gasless_message": gaslessMessage?.toJson(),
      "rent_budget_amount": rentBudgetAmount,
      "execution_allowance_amount": executionAllowanceAmount,
      "forward_amount": forwardAmount,
      "fine_amount": fineAmount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [offer_address]: Address of the smart contract of the offer on the TON blockchain
  /// * [expiration_date]: Point in time (Unix timestamp) when the offer will expire
  /// * [message]: The message that must be sent for a regular transfer
  /// * [gasless_message]: The message that must be sent for a gasless transfer; may be null if gasless transfer isn't available
  /// * [rent_budget_amount]: The amount included in the message for rent of the offer smart contract, in the smallest units of TON Grams; 0 if none
  /// * [execution_allowance_amount]: The amount included in the message for execution of the offer smart contract, in the smallest units of TON Grams; 0 if none
  /// * [forward_amount]: The amount forwarded with the gift transfer on acceptance of the offer, in the smallest units of TON Grams; 0 if none
  /// * [fine_amount]: The expected fine for cancellation of the offer, in the smallest units of TON Grams; 0 if none.. The final fine will be known after the cancellation is executed on the TON blockchain
  GiftOnChainPurchaseOfferTransaction copyWith({
    String? offerAddress,
    int? expirationDate,
    TonWalletMessage? message,
    TonWalletMessage? gaslessMessage,
    int? rentBudgetAmount,
    int? executionAllowanceAmount,
    int? forwardAmount,
    int? fineAmount,
    dynamic extra,
    int? clientId,
  }) =>
      GiftOnChainPurchaseOfferTransaction(
        offerAddress: offerAddress ?? this.offerAddress,
        expirationDate: expirationDate ?? this.expirationDate,
        message: message ?? this.message,
        gaslessMessage: gaslessMessage ?? this.gaslessMessage,
        rentBudgetAmount: rentBudgetAmount ?? this.rentBudgetAmount,
        executionAllowanceAmount:
            executionAllowanceAmount ?? this.executionAllowanceAmount,
        forwardAmount: forwardAmount ?? this.forwardAmount,
        fineAmount: fineAmount ?? this.fineAmount,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainPurchaseOfferTransaction';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
