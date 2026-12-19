part of '../tdapi.dart';

/// **CancelGiftOnChainPurchaseOffer** *(cancelGiftOnChainPurchaseOffer)* - TDLib function
///
/// Cancels an on-chain gift purchase offer sent by the current user; can be used only if getOption("can_use_ton_wallet").. A fine may be charged if the offer is canceled before it expires.. Returns the transaction that must be sent from the TON wallet of the current user to cancel the offer. The offer is canceled only after the transaction is executed on the TON blockchain.
///
/// * [messageId]: Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000.
///
/// [GiftOnChainPurchaseOfferTransaction] is returned on completion.
final class CancelGiftOnChainPurchaseOffer extends TdFunction {
  /// **CancelGiftOnChainPurchaseOffer** *(cancelGiftOnChainPurchaseOffer)* - TDLib function
  ///
  /// Cancels an on-chain gift purchase offer sent by the current user; can be used only if getOption("can_use_ton_wallet").. A fine may be charged if the offer is canceled before it expires.. Returns the transaction that must be sent from the TON wallet of the current user to cancel the offer. The offer is canceled only after the transaction is executed on the TON blockchain.
  ///
  /// * [messageId]: Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000.
  ///
  /// [GiftOnChainPurchaseOfferTransaction] is returned on completion.
  const CancelGiftOnChainPurchaseOffer({
    required this.messageId,
  });

  /// Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
  final int messageId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "message_id": messageId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [message_id]: Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
  CancelGiftOnChainPurchaseOffer copyWith({
    int? messageId,
  }) =>
      CancelGiftOnChainPurchaseOffer(
        messageId: messageId ?? this.messageId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'cancelGiftOnChainPurchaseOffer';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
