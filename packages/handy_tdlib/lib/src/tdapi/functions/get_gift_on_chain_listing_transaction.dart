part of '../tdapi.dart';

/// **GetGiftOnChainListingTransaction** *(getGiftOnChainListingTransaction)* - TDLib function
///
/// Returns a transaction that must be sent from the TON wallet of the current user to put an upgraded gift for which upgradedGift.uses_on_chain_resale is true up for sale,. or to change the price of a gift for which giftResaleParameters.is_fixed_on_chain and giftResaleParameters.can_be_managed are true; can be used only if getOption("can_use_ton_wallet").. The type of the sale is chosen by the server. The gift is put up for sale only after the transaction is executed on the TON blockchain and the sale smart contract. confirms that it has received the gift. The price of the gift minus the fee specified in upgradedGift.fee_basis_points will be received by the TON wallet. of the current user when the gift is sold. If giftResaleParameters.is_fixed_on_chain is false, then the current sale must be canceled first. using getGiftOnChainDelistingTransaction to change the price of the gift.
///
/// * [giftName]: Name of the upgraded gift.
/// * [gramAmount]: The price of the gift that the buyer will pay, in the smallest units of TON Grams. The price in 1/100 of a Gram must be in the range. getOption("gift_resale_gram_cent_count_min")-getOption("gift_resale_gram_cent_count_max").
///
/// [GiftOnChainSaleTransaction] is returned on completion.
final class GetGiftOnChainListingTransaction extends TdFunction {
  /// **GetGiftOnChainListingTransaction** *(getGiftOnChainListingTransaction)* - TDLib function
  ///
  /// Returns a transaction that must be sent from the TON wallet of the current user to put an upgraded gift for which upgradedGift.uses_on_chain_resale is true up for sale,. or to change the price of a gift for which giftResaleParameters.is_fixed_on_chain and giftResaleParameters.can_be_managed are true; can be used only if getOption("can_use_ton_wallet").. The type of the sale is chosen by the server. The gift is put up for sale only after the transaction is executed on the TON blockchain and the sale smart contract. confirms that it has received the gift. The price of the gift minus the fee specified in upgradedGift.fee_basis_points will be received by the TON wallet. of the current user when the gift is sold. If giftResaleParameters.is_fixed_on_chain is false, then the current sale must be canceled first. using getGiftOnChainDelistingTransaction to change the price of the gift.
  ///
  /// * [giftName]: Name of the upgraded gift.
  /// * [gramAmount]: The price of the gift that the buyer will pay, in the smallest units of TON Grams. The price in 1/100 of a Gram must be in the range. getOption("gift_resale_gram_cent_count_min")-getOption("gift_resale_gram_cent_count_max").
  ///
  /// [GiftOnChainSaleTransaction] is returned on completion.
  const GetGiftOnChainListingTransaction({
    required this.giftName,
    required this.gramAmount,
  });

  /// Name of the upgraded gift
  final String giftName;

  /// The price of the gift that the buyer will pay, in the smallest units of TON Grams. The price in 1/100 of a Gram must be in the range. getOption("gift_resale_gram_cent_count_min")-getOption("gift_resale_gram_cent_count_max")
  final int gramAmount;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "gift_name": giftName,
      "gram_amount": gramAmount,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [gift_name]: Name of the upgraded gift
  /// * [gram_amount]: The price of the gift that the buyer will pay, in the smallest units of TON Grams. The price in 1/100 of a Gram must be in the range. getOption("gift_resale_gram_cent_count_min")-getOption("gift_resale_gram_cent_count_max")
  GetGiftOnChainListingTransaction copyWith({
    String? giftName,
    int? gramAmount,
  }) =>
      GetGiftOnChainListingTransaction(
        giftName: giftName ?? this.giftName,
        gramAmount: gramAmount ?? this.gramAmount,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getGiftOnChainListingTransaction';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
