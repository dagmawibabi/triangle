part of '../tdapi.dart';

/// **WithdrawGrams** *(withdrawGrams)* - TDLib function
///
/// Withdraws all available TON Grams of the current user directly to the TON wallet of the current user, which is created automatically if the user has no wallet yet.. The user must have a valid temporary password; see createTemporaryPassword. If the wallet is being created, then the request fails with the error "WALLET_CREATING" and must be repeated later.. The withdrawal is completed only after the transaction is confirmed on the TON blockchain.
///
/// [Ok] is returned on completion.
final class WithdrawGrams extends TdFunction {
  /// **WithdrawGrams** *(withdrawGrams)* - TDLib function
  ///
  /// Withdraws all available TON Grams of the current user directly to the TON wallet of the current user, which is created automatically if the user has no wallet yet.. The user must have a valid temporary password; see createTemporaryPassword. If the wallet is being created, then the request fails with the error "WALLET_CREATING" and must be repeated later.. The withdrawal is completed only after the transaction is confirmed on the TON blockchain.
  ///
  /// [Ok] is returned on completion.
  const WithdrawGrams();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "@extra": extra,
    };
  }

  /// Copy instance with no modifications.
  WithdrawGrams copyWith() => const WithdrawGrams();

  /// TDLib object type
  static const String defaultObjectId = 'withdrawGrams';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
