part of '../tdapi.dart';

/// **GetTonWalletStakeTransaction** *(getTonWalletStakeTransaction)* - TDLib function
///
/// Returns a transaction for staking of TON Grams from the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking").. The staked amount is 1000000000 less than the amount attached to the transaction; the rest will be returned to the wallet.
///
/// * [amount]: The amount to be attached to the transaction, in the smallest units of TON Grams; must be greater than 1000000000. Ignored if stake_all is true.
/// * [stakeAll]: Pass true to stake the whole balance of the wallet except the amount reserved for a future withdrawal.
///
/// [TonWalletStakingTransaction] is returned on completion.
final class GetTonWalletStakeTransaction extends TdFunction {
  /// **GetTonWalletStakeTransaction** *(getTonWalletStakeTransaction)* - TDLib function
  ///
  /// Returns a transaction for staking of TON Grams from the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking").. The staked amount is 1000000000 less than the amount attached to the transaction; the rest will be returned to the wallet.
  ///
  /// * [amount]: The amount to be attached to the transaction, in the smallest units of TON Grams; must be greater than 1000000000. Ignored if stake_all is true.
  /// * [stakeAll]: Pass true to stake the whole balance of the wallet except the amount reserved for a future withdrawal.
  ///
  /// [TonWalletStakingTransaction] is returned on completion.
  const GetTonWalletStakeTransaction({
    required this.amount,
    required this.stakeAll,
  });

  /// The amount to be attached to the transaction, in the smallest units of TON Grams; must be greater than 1000000000. Ignored if stake_all is true
  final int amount;

  /// Pass true to stake the whole balance of the wallet except the amount reserved for a future withdrawal
  final bool stakeAll;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "amount": amount,
      "stake_all": stakeAll,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [amount]: The amount to be attached to the transaction, in the smallest units of TON Grams; must be greater than 1000000000. Ignored if stake_all is true
  /// * [stake_all]: Pass true to stake the whole balance of the wallet except the amount reserved for a future withdrawal
  GetTonWalletStakeTransaction copyWith({
    int? amount,
    bool? stakeAll,
  }) =>
      GetTonWalletStakeTransaction(
        amount: amount ?? this.amount,
        stakeAll: stakeAll ?? this.stakeAll,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getTonWalletStakeTransaction';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
