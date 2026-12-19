part of '../tdapi.dart';

/// **GiftOnChainSaleTransaction** *(giftOnChainSaleTransaction)* - parent
///
/// Describes a transaction that must be sent from the TON wallet of the current user.
sealed class GiftOnChainSaleTransaction extends TdObject {
  /// **GiftOnChainSaleTransaction** *(giftOnChainSaleTransaction)* - parent
  ///
  /// Describes a transaction that must be sent from the TON wallet of the current user.
  const GiftOnChainSaleTransaction();

  /// a GiftOnChainSaleTransaction return type can be :
  /// * [GiftOnChainSaleTransactionFragment]
  /// * [GiftOnChainSaleTransactionFixedPrice]
  factory GiftOnChainSaleTransaction.fromJson(Map<String, dynamic> json) {
    switch (json["@type"]) {
      case GiftOnChainSaleTransactionFragment.defaultObjectId:
        return GiftOnChainSaleTransactionFragment.fromJson(json);
      case GiftOnChainSaleTransactionFixedPrice.defaultObjectId:
        return GiftOnChainSaleTransactionFixedPrice.fromJson(json);
      default:
        throw FormatException(
          "Unknown object ${json["@type"]} (expected child of GiftOnChainSaleTransaction)",
          json,
        );
    }
  }

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson();

  /// Copy instance with no modifications.
  GiftOnChainSaleTransaction copyWith();

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainSaleTransaction';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **GiftOnChainSaleTransactionFragment** *(giftOnChainSaleTransactionFragment)* - child of GiftOnChainSaleTransaction
///
/// The transaction for a gift sold on-chain on Fragment. The transaction consists of one message, which must be sent to nft_address. with gram_amount attached and with payload as the message body. Use sendTonWalletTransaction to send the transaction.
///
/// * [nftAddress]: Address on the TON blockchain to which the transaction must be sent.
/// * [payload]: Body of the transaction message; may be empty.
/// * [gramAmount]: The amount that must be sent with the transaction, in the smallest units of TON Grams.
/// * [isGaslessTransferAvailable]: True, if the transaction can be sent as a gasless transfer.
final class GiftOnChainSaleTransactionFragment
    extends GiftOnChainSaleTransaction {
  /// **GiftOnChainSaleTransactionFragment** *(giftOnChainSaleTransactionFragment)* - child of GiftOnChainSaleTransaction
  ///
  /// The transaction for a gift sold on-chain on Fragment. The transaction consists of one message, which must be sent to nft_address. with gram_amount attached and with payload as the message body. Use sendTonWalletTransaction to send the transaction.
  ///
  /// * [nftAddress]: Address on the TON blockchain to which the transaction must be sent.
  /// * [payload]: Body of the transaction message; may be empty.
  /// * [gramAmount]: The amount that must be sent with the transaction, in the smallest units of TON Grams.
  /// * [isGaslessTransferAvailable]: True, if the transaction can be sent as a gasless transfer.
  const GiftOnChainSaleTransactionFragment({
    required this.nftAddress,
    required this.payload,
    required this.gramAmount,
    required this.isGaslessTransferAvailable,
    this.extra,
    this.clientId,
  });

  /// Address on the TON blockchain to which the transaction must be sent
  final String nftAddress;

  /// Body of the transaction message; may be empty
  final String payload;

  /// The amount that must be sent with the transaction, in the smallest units of TON Grams
  final int gramAmount;

  /// True, if the transaction can be sent as a gasless transfer
  final bool isGaslessTransferAvailable;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory GiftOnChainSaleTransactionFragment.fromJson(
          Map<String, dynamic> json) =>
      GiftOnChainSaleTransactionFragment(
        nftAddress: json['nft_address'],
        payload: json['payload'],
        gramAmount: json['gram_amount'] is int
            ? json['gram_amount']
            : int.parse(json['gram_amount']),
        isGaslessTransferAvailable: json['is_gasless_transfer_available'],
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft_address": nftAddress,
      "payload": payload,
      "gram_amount": gramAmount,
      "is_gasless_transfer_available": isGaslessTransferAvailable,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft_address]: Address on the TON blockchain to which the transaction must be sent
  /// * [payload]: Body of the transaction message; may be empty
  /// * [gram_amount]: The amount that must be sent with the transaction, in the smallest units of TON Grams
  /// * [is_gasless_transfer_available]: True, if the transaction can be sent as a gasless transfer
  @override
  GiftOnChainSaleTransactionFragment copyWith({
    String? nftAddress,
    String? payload,
    int? gramAmount,
    bool? isGaslessTransferAvailable,
    dynamic extra,
    int? clientId,
  }) =>
      GiftOnChainSaleTransactionFragment(
        nftAddress: nftAddress ?? this.nftAddress,
        payload: payload ?? this.payload,
        gramAmount: gramAmount ?? this.gramAmount,
        isGaslessTransferAvailable:
            isGaslessTransferAvailable ?? this.isGaslessTransferAvailable,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainSaleTransactionFragment';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **GiftOnChainSaleTransactionFixedPrice** *(giftOnChainSaleTransactionFixedPrice)* - child of GiftOnChainSaleTransaction
///
/// The transaction for a gift sold on-chain using a fixed-price sale contract. All messages must be signed and sent in one transfer in the specified order.. Use sendTonWalletTransaction with regular_transaction_data and gasless_transaction_data created from messages and gasless_messages respectively to send the transaction.
///
/// * [saleAddress]: Address of the sale smart contract on the TON blockchain.
/// * [messages]: The messages that must be sent for a regular transfer.
/// * [gaslessMessages]: The messages that must be sent for a gasless transfer instead of messages; empty if gasless transfer isn't available.
final class GiftOnChainSaleTransactionFixedPrice
    extends GiftOnChainSaleTransaction {
  /// **GiftOnChainSaleTransactionFixedPrice** *(giftOnChainSaleTransactionFixedPrice)* - child of GiftOnChainSaleTransaction
  ///
  /// The transaction for a gift sold on-chain using a fixed-price sale contract. All messages must be signed and sent in one transfer in the specified order.. Use sendTonWalletTransaction with regular_transaction_data and gasless_transaction_data created from messages and gasless_messages respectively to send the transaction.
  ///
  /// * [saleAddress]: Address of the sale smart contract on the TON blockchain.
  /// * [messages]: The messages that must be sent for a regular transfer.
  /// * [gaslessMessages]: The messages that must be sent for a gasless transfer instead of messages; empty if gasless transfer isn't available.
  const GiftOnChainSaleTransactionFixedPrice({
    required this.saleAddress,
    required this.messages,
    required this.gaslessMessages,
    this.extra,
    this.clientId,
  });

  /// Address of the sale smart contract on the TON blockchain
  final String saleAddress;

  /// The messages that must be sent for a regular transfer
  final List<TonWalletMessage> messages;

  /// The messages that must be sent for a gasless transfer instead of messages; empty if gasless transfer isn't available
  final List<TonWalletMessage> gaslessMessages;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory GiftOnChainSaleTransactionFixedPrice.fromJson(
          Map<String, dynamic> json) =>
      GiftOnChainSaleTransactionFixedPrice(
        saleAddress: json['sale_address'],
        messages: List<TonWalletMessage>.from((json['messages'] ?? [])
            .map((item) => TonWalletMessage.fromJson(item))
            .toList()),
        gaslessMessages: List<TonWalletMessage>.from(
            (json['gasless_messages'] ?? [])
                .map((item) => TonWalletMessage.fromJson(item))
                .toList()),
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "sale_address": saleAddress,
      "messages": messages.map((i) => i.toJson()).toList(),
      "gasless_messages": gaslessMessages.map((i) => i.toJson()).toList(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [sale_address]: Address of the sale smart contract on the TON blockchain
  /// * [messages]: The messages that must be sent for a regular transfer
  /// * [gasless_messages]: The messages that must be sent for a gasless transfer instead of messages; empty if gasless transfer isn't available
  @override
  GiftOnChainSaleTransactionFixedPrice copyWith({
    String? saleAddress,
    List<TonWalletMessage>? messages,
    List<TonWalletMessage>? gaslessMessages,
    dynamic extra,
    int? clientId,
  }) =>
      GiftOnChainSaleTransactionFixedPrice(
        saleAddress: saleAddress ?? this.saleAddress,
        messages: messages ?? this.messages,
        gaslessMessages: gaslessMessages ?? this.gaslessMessages,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainSaleTransactionFixedPrice';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
