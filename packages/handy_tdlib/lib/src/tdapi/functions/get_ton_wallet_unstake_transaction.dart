part of '../tdapi.dart';

/// **GetTonWalletUnstakeTransaction** *(getTonWalletUnstakeTransaction)* - TDLib function
///
/// Returns a transaction for withdrawal of staked TON Grams to the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking").. The withdrawn TON Grams are either received immediately or added to tonWalletStakingInfo.pending_amount and received automatically after the end of the current staking round.
///
/// * [amount]: The amount to withdraw, in the smallest units of TON Grams. Ignored if withdraw_all is true.
/// * [withdrawAll]: Pass true to withdraw all staked TON Grams.
///
/// [TonWalletStakingTransaction] is returned on completion.
final class GetTonWalletUnstakeTransaction extends TdFunction {
  /// **GetTonWalletUnstakeTransaction** *(getTonWalletUnstakeTransaction)* - TDLib function
  ///
  /// Returns a transaction for withdrawal of staked TON Grams to the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking").. The withdrawn TON Grams are either received immediately or added to tonWalletStakingInfo.pending_amount and received automatically after the end of the current staking round.
  ///
  /// * [amount]: The amount to withdraw, in the smallest units of TON Grams. Ignored if withdraw_all is true.
  /// * [withdrawAll]: Pass true to withdraw all staked TON Grams.
  ///
  /// [TonWalletStakingTransaction] is returned on completion.
  const GetTonWalletUnstakeTransaction({
    required this.amount,
    required this.withdrawAll,
  });

  /// The amount to withdraw, in the smallest units of TON Grams. Ignored if withdraw_all is true
  final int amount;

  /// Pass true to withdraw all staked TON Grams
  final bool withdrawAll;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "amount": amount,
      "withdraw_all": withdrawAll,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [amount]: The amount to withdraw, in the smallest units of TON Grams. Ignored if withdraw_all is true
  /// * [withdraw_all]: Pass true to withdraw all staked TON Grams
  GetTonWalletUnstakeTransaction copyWith({
    int? amount,
    bool? withdrawAll,
  }) =>
      GetTonWalletUnstakeTransaction(
        amount: amount ?? this.amount,
        withdrawAll: withdrawAll ?? this.withdrawAll,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getTonWalletUnstakeTransaction';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
