part of '../tdapi.dart';

/// **AcceptGiftOnChainPurchaseOffer** *(acceptGiftOnChainPurchaseOffer)* - TDLib function
///
/// Accepts an on-chain gift purchase offer received by the current user; can be used only if getOption("can_use_ton_wallet"). The gift must not be listed for sale.. Other offers for the gift will be canceled after the gift is sold.. Returns the transaction that must be sent from the TON wallet of the current user to accept the offer. The offer is accepted only after the transaction is executed on the TON blockchain. and the gift is transferred to the buyer.
///
/// * [messageId]: Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000.
///
/// [GiftOnChainPurchaseOfferTransaction] is returned on completion.
final class AcceptGiftOnChainPurchaseOffer extends TdFunction {
  /// **AcceptGiftOnChainPurchaseOffer** *(acceptGiftOnChainPurchaseOffer)* - TDLib function
  ///
  /// Accepts an on-chain gift purchase offer received by the current user; can be used only if getOption("can_use_ton_wallet"). The gift must not be listed for sale.. Other offers for the gift will be canceled after the gift is sold.. Returns the transaction that must be sent from the TON wallet of the current user to accept the offer. The offer is accepted only after the transaction is executed on the TON blockchain. and the gift is transferred to the buyer.
  ///
  /// * [messageId]: Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000.
  ///
  /// [GiftOnChainPurchaseOfferTransaction] is returned on completion.
  const AcceptGiftOnChainPurchaseOffer({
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
  AcceptGiftOnChainPurchaseOffer copyWith({
    int? messageId,
  }) =>
      AcceptGiftOnChainPurchaseOffer(
        messageId: messageId ?? this.messageId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'acceptGiftOnChainPurchaseOffer';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
