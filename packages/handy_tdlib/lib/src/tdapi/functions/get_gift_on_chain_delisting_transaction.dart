part of '../tdapi.dart';

/// **GetGiftOnChainDelistingTransaction** *(getGiftOnChainDelistingTransaction)* - TDLib function
///
/// Returns a transaction that must be sent from the TON wallet of the current user to cancel the on-chain sale of an upgraded gift for which giftResaleParameters.can_be_managed is true;. can be used only if getOption("can_use_ton_wallet"). The sale is canceled only after the transaction is executed on the TON blockchain.. Then, the gift will be in the TON wallet of the current user.
///
/// * [giftName]: Name of the upgraded gift.
///
/// [GiftOnChainSaleTransaction] is returned on completion.
final class GetGiftOnChainDelistingTransaction extends TdFunction {
  /// **GetGiftOnChainDelistingTransaction** *(getGiftOnChainDelistingTransaction)* - TDLib function
  ///
  /// Returns a transaction that must be sent from the TON wallet of the current user to cancel the on-chain sale of an upgraded gift for which giftResaleParameters.can_be_managed is true;. can be used only if getOption("can_use_ton_wallet"). The sale is canceled only after the transaction is executed on the TON blockchain.. Then, the gift will be in the TON wallet of the current user.
  ///
  /// * [giftName]: Name of the upgraded gift.
  ///
  /// [GiftOnChainSaleTransaction] is returned on completion.
  const GetGiftOnChainDelistingTransaction({
    required this.giftName,
  });

  /// Name of the upgraded gift
  final String giftName;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "gift_name": giftName,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [gift_name]: Name of the upgraded gift
  GetGiftOnChainDelistingTransaction copyWith({
    String? giftName,
  }) =>
      GetGiftOnChainDelistingTransaction(
        giftName: giftName ?? this.giftName,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getGiftOnChainDelistingTransaction';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
