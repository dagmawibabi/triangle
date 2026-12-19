part of '../tdapi.dart';

/// **GetTonWalletStakingInfo** *(getTonWalletStakingInfo)* - TDLib function
///
/// Returns information about staking of TON Grams from the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking").. The information may be up to 2 minutes old. The method must be called again 3-5 seconds after a staking transaction is sent.
///
/// [TonWalletStakingInfo] is returned on completion.
final class GetTonWalletStakingInfo extends TdFunction {
  /// **GetTonWalletStakingInfo** *(getTonWalletStakingInfo)* - TDLib function
  ///
  /// Returns information about staking of TON Grams from the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking").. The information may be up to 2 minutes old. The method must be called again 3-5 seconds after a staking transaction is sent.
  ///
  /// [TonWalletStakingInfo] is returned on completion.
  const GetTonWalletStakingInfo();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "@extra": extra,
    };
  }

  /// Copy instance with no modifications.
  GetTonWalletStakingInfo copyWith() => const GetTonWalletStakingInfo();

  /// TDLib object type
  static const String defaultObjectId = 'getTonWalletStakingInfo';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
