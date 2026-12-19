part of '../tdapi.dart';

/// **GiftResaleParameters** *(giftResaleParameters)* - basic class
///
/// Describes parameters of a unique gift available for resale.
///
/// * [starCount]: Resale price of the gift in Telegram Stars.
/// * [gramCentCount]: Resale price of the gift in 1/100 of a TON Gram.
/// * [gramAmount]: Exact resale price of the gift, in the smallest units of TON Grams; must be passed to getGiftOnChainPurchaseTransaction if upgradedGift.uses_on_chain_resale is true.
/// * [gramOnly]: True, if the gift can be bought only using Grams.
/// * [isFixedOnChain]: True, if the gift is sold on-chain using a fixed-price sale contract.
/// * [canBeManaged]: True, if the sale of the gift is managed by the current user. If upgradedGift.uses_on_chain_resale is true, then the sale can be canceled. using getGiftOnChainDelistingTransaction, and the price can be changed using getGiftOnChainListingTransaction if is_fixed_on_chain is true.. Otherwise, the price can be changed and the sale can be canceled using setGiftResalePrice.
final class GiftResaleParameters extends TdObject {
  /// **GiftResaleParameters** *(giftResaleParameters)* - basic class
  ///
  /// Describes parameters of a unique gift available for resale.
  ///
  /// * [starCount]: Resale price of the gift in Telegram Stars.
  /// * [gramCentCount]: Resale price of the gift in 1/100 of a TON Gram.
  /// * [gramAmount]: Exact resale price of the gift, in the smallest units of TON Grams; must be passed to getGiftOnChainPurchaseTransaction if upgradedGift.uses_on_chain_resale is true.
  /// * [gramOnly]: True, if the gift can be bought only using Grams.
  /// * [isFixedOnChain]: True, if the gift is sold on-chain using a fixed-price sale contract.
  /// * [canBeManaged]: True, if the sale of the gift is managed by the current user. If upgradedGift.uses_on_chain_resale is true, then the sale can be canceled. using getGiftOnChainDelistingTransaction, and the price can be changed using getGiftOnChainListingTransaction if is_fixed_on_chain is true.. Otherwise, the price can be changed and the sale can be canceled using setGiftResalePrice.
  const GiftResaleParameters({
    required this.starCount,
    required this.gramCentCount,
    required this.gramAmount,
    required this.gramOnly,
    required this.isFixedOnChain,
    required this.canBeManaged,
  });

  /// Resale price of the gift in Telegram Stars
  final int starCount;

  /// Resale price of the gift in 1/100 of a TON Gram
  final int gramCentCount;

  /// Exact resale price of the gift, in the smallest units of TON Grams; must be passed to getGiftOnChainPurchaseTransaction if upgradedGift.uses_on_chain_resale is true
  final int gramAmount;

  /// True, if the gift can be bought only using Grams
  final bool gramOnly;

  /// True, if the gift is sold on-chain using a fixed-price sale contract
  final bool isFixedOnChain;

  /// True, if the sale of the gift is managed by the current user. If upgradedGift.uses_on_chain_resale is true, then the sale can be canceled. using getGiftOnChainDelistingTransaction, and the price can be changed using getGiftOnChainListingTransaction if is_fixed_on_chain is true.. Otherwise, the price can be changed and the sale can be canceled using setGiftResalePrice
  final bool canBeManaged;

  /// Parse from a json
  factory GiftResaleParameters.fromJson(Map<String, dynamic> json) =>
      GiftResaleParameters(
        starCount: json['star_count'],
        gramCentCount: json['gram_cent_count'],
        gramAmount: json['gram_amount'] is int
            ? json['gram_amount']
            : int.parse(json['gram_amount']),
        gramOnly: json['gram_only'],
        isFixedOnChain: json['is_fixed_on_chain'],
        canBeManaged: json['can_be_managed'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "star_count": starCount,
      "gram_cent_count": gramCentCount,
      "gram_amount": gramAmount,
      "gram_only": gramOnly,
      "is_fixed_on_chain": isFixedOnChain,
      "can_be_managed": canBeManaged,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [star_count]: Resale price of the gift in Telegram Stars
  /// * [gram_cent_count]: Resale price of the gift in 1/100 of a TON Gram
  /// * [gram_amount]: Exact resale price of the gift, in the smallest units of TON Grams; must be passed to getGiftOnChainPurchaseTransaction if upgradedGift.uses_on_chain_resale is true
  /// * [gram_only]: True, if the gift can be bought only using Grams
  /// * [is_fixed_on_chain]: True, if the gift is sold on-chain using a fixed-price sale contract
  /// * [can_be_managed]: True, if the sale of the gift is managed by the current user. If upgradedGift.uses_on_chain_resale is true, then the sale can be canceled. using getGiftOnChainDelistingTransaction, and the price can be changed using getGiftOnChainListingTransaction if is_fixed_on_chain is true.. Otherwise, the price can be changed and the sale can be canceled using setGiftResalePrice
  GiftResaleParameters copyWith({
    int? starCount,
    int? gramCentCount,
    int? gramAmount,
    bool? gramOnly,
    bool? isFixedOnChain,
    bool? canBeManaged,
  }) =>
      GiftResaleParameters(
        starCount: starCount ?? this.starCount,
        gramCentCount: gramCentCount ?? this.gramCentCount,
        gramAmount: gramAmount ?? this.gramAmount,
        gramOnly: gramOnly ?? this.gramOnly,
        isFixedOnChain: isFixedOnChain ?? this.isFixedOnChain,
        canBeManaged: canBeManaged ?? this.canBeManaged,
      );

  /// TDLib object type
  static const String defaultObjectId = 'giftResaleParameters';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
