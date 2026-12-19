part of '../tdapi.dart';

/// **SendGiftOnChainPurchaseOffer** *(sendGiftOnChainPurchaseOffer)* - TDLib function
///
/// Sends an on-chain offer to purchase an upgraded gift for TON Grams;. can be used only if getOption("can_use_ton_wallet") and getOption("can_send_on_chain_gift_purchase_offers").. Returns the transaction that must be sent from the TON wallet of the current user to create the offer. The offer is created only after the transaction is executed on the TON blockchain.
///
/// * [giftName]: Name of the upgraded gift.
/// * [gramAmount]: The price offered for the gift, in the smallest units of TON Grams; must be at least upgradedGift.min_on_chain_purchase_offer_gram_amount.
/// * [duration]: Duration of the offer, in seconds; must be one of 21600, 43200, 86400, 129600, 172800, or 259200.
///
/// [GiftOnChainPurchaseOfferTransaction] is returned on completion.
final class SendGiftOnChainPurchaseOffer extends TdFunction {
  /// **SendGiftOnChainPurchaseOffer** *(sendGiftOnChainPurchaseOffer)* - TDLib function
  ///
  /// Sends an on-chain offer to purchase an upgraded gift for TON Grams;. can be used only if getOption("can_use_ton_wallet") and getOption("can_send_on_chain_gift_purchase_offers").. Returns the transaction that must be sent from the TON wallet of the current user to create the offer. The offer is created only after the transaction is executed on the TON blockchain.
  ///
  /// * [giftName]: Name of the upgraded gift.
  /// * [gramAmount]: The price offered for the gift, in the smallest units of TON Grams; must be at least upgradedGift.min_on_chain_purchase_offer_gram_amount.
  /// * [duration]: Duration of the offer, in seconds; must be one of 21600, 43200, 86400, 129600, 172800, or 259200.
  ///
  /// [GiftOnChainPurchaseOfferTransaction] is returned on completion.
  const SendGiftOnChainPurchaseOffer({
    required this.giftName,
    required this.gramAmount,
    required this.duration,
  });

  /// Name of the upgraded gift
  final String giftName;

  /// The price offered for the gift, in the smallest units of TON Grams; must be at least upgradedGift.min_on_chain_purchase_offer_gram_amount
  final int gramAmount;

  /// Duration of the offer, in seconds; must be one of 21600, 43200, 86400, 129600, 172800, or 259200
  final int duration;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "gift_name": giftName,
      "gram_amount": gramAmount,
      "duration": duration,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [gift_name]: Name of the upgraded gift
  /// * [gram_amount]: The price offered for the gift, in the smallest units of TON Grams; must be at least upgradedGift.min_on_chain_purchase_offer_gram_amount
  /// * [duration]: Duration of the offer, in seconds; must be one of 21600, 43200, 86400, 129600, 172800, or 259200
  SendGiftOnChainPurchaseOffer copyWith({
    String? giftName,
    int? gramAmount,
    int? duration,
  }) =>
      SendGiftOnChainPurchaseOffer(
        giftName: giftName ?? this.giftName,
        gramAmount: gramAmount ?? this.gramAmount,
        duration: duration ?? this.duration,
      );

  /// TDLib object type
  static const String defaultObjectId = 'sendGiftOnChainPurchaseOffer';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
