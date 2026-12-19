part of '../tdapi.dart';

/// **TonWalletStakingInfo** *(tonWalletStakingInfo)* - basic class
///
/// Contains information about staking of TON Grams from the TON wallet of the current user.
///
/// * [isHalted]: True, if staking is temporarily halted; all staking operations are unavailable.
/// * [areDepositsClosed]: True, if new deposits aren't accepted; staked TON Grams can still be withdrawn.
/// * [annualRate]: Estimated annual rate of return for the current staking round as a fraction; for example, 0.114 means 11.4% per year. The rate isn't guaranteed.
/// * [stakedAmount]: The current value of staked TON Grams, in the smallest units of TON Grams; grows automatically as staking rewards are received.
/// * [availableAmount]: The part of staked_amount that can be withdrawn immediately, in the smallest units of TON Grams.
/// * [pendingAmount]: The amount that will be automatically received after the end of the current staking round, in the smallest units of TON Grams.
/// * [roundCloseDate]: Point in time (Unix timestamp) when the current staking round ends.
final class TonWalletStakingInfo extends TdObject {
  /// **TonWalletStakingInfo** *(tonWalletStakingInfo)* - basic class
  ///
  /// Contains information about staking of TON Grams from the TON wallet of the current user.
  ///
  /// * [isHalted]: True, if staking is temporarily halted; all staking operations are unavailable.
  /// * [areDepositsClosed]: True, if new deposits aren't accepted; staked TON Grams can still be withdrawn.
  /// * [annualRate]: Estimated annual rate of return for the current staking round as a fraction; for example, 0.114 means 11.4% per year. The rate isn't guaranteed.
  /// * [stakedAmount]: The current value of staked TON Grams, in the smallest units of TON Grams; grows automatically as staking rewards are received.
  /// * [availableAmount]: The part of staked_amount that can be withdrawn immediately, in the smallest units of TON Grams.
  /// * [pendingAmount]: The amount that will be automatically received after the end of the current staking round, in the smallest units of TON Grams.
  /// * [roundCloseDate]: Point in time (Unix timestamp) when the current staking round ends.
  const TonWalletStakingInfo({
    required this.isHalted,
    required this.areDepositsClosed,
    required this.annualRate,
    required this.stakedAmount,
    required this.availableAmount,
    required this.pendingAmount,
    required this.roundCloseDate,
    this.extra,
    this.clientId,
  });

  /// True, if staking is temporarily halted; all staking operations are unavailable
  final bool isHalted;

  /// True, if new deposits aren't accepted; staked TON Grams can still be withdrawn
  final bool areDepositsClosed;

  /// Estimated annual rate of return for the current staking round as a fraction; for example, 0.114 means 11.4% per year. The rate isn't guaranteed
  final double annualRate;

  /// The current value of staked TON Grams, in the smallest units of TON Grams; grows automatically as staking rewards are received
  final int stakedAmount;

  /// The part of staked_amount that can be withdrawn immediately, in the smallest units of TON Grams
  final int availableAmount;

  /// The amount that will be automatically received after the end of the current staking round, in the smallest units of TON Grams
  final int pendingAmount;

  /// Point in time (Unix timestamp) when the current staking round ends
  final int roundCloseDate;

  /// [extra] callback sign
  @override
  final dynamic extra;

  /// [clientId] client identifier
  @override
  final int? clientId;

  /// Parse from a json
  factory TonWalletStakingInfo.fromJson(Map<String, dynamic> json) =>
      TonWalletStakingInfo(
        isHalted: json['is_halted'],
        areDepositsClosed: json['are_deposits_closed'],
        annualRate: json['annual_rate'],
        stakedAmount: json['staked_amount'] is int
            ? json['staked_amount']
            : int.parse(json['staked_amount']),
        availableAmount: json['available_amount'] is int
            ? json['available_amount']
            : int.parse(json['available_amount']),
        pendingAmount: json['pending_amount'] is int
            ? json['pending_amount']
            : int.parse(json['pending_amount']),
        roundCloseDate: json['round_close_date'],
        extra: json['@extra'],
        clientId: json['@client_id'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "is_halted": isHalted,
      "are_deposits_closed": areDepositsClosed,
      "annual_rate": annualRate,
      "staked_amount": stakedAmount,
      "available_amount": availableAmount,
      "pending_amount": pendingAmount,
      "round_close_date": roundCloseDate,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [is_halted]: True, if staking is temporarily halted; all staking operations are unavailable
  /// * [are_deposits_closed]: True, if new deposits aren't accepted; staked TON Grams can still be withdrawn
  /// * [annual_rate]: Estimated annual rate of return for the current staking round as a fraction; for example, 0.114 means 11.4% per year. The rate isn't guaranteed
  /// * [staked_amount]: The current value of staked TON Grams, in the smallest units of TON Grams; grows automatically as staking rewards are received
  /// * [available_amount]: The part of staked_amount that can be withdrawn immediately, in the smallest units of TON Grams
  /// * [pending_amount]: The amount that will be automatically received after the end of the current staking round, in the smallest units of TON Grams
  /// * [round_close_date]: Point in time (Unix timestamp) when the current staking round ends
  TonWalletStakingInfo copyWith({
    bool? isHalted,
    bool? areDepositsClosed,
    double? annualRate,
    int? stakedAmount,
    int? availableAmount,
    int? pendingAmount,
    int? roundCloseDate,
    dynamic extra,
    int? clientId,
  }) =>
      TonWalletStakingInfo(
        isHalted: isHalted ?? this.isHalted,
        areDepositsClosed: areDepositsClosed ?? this.areDepositsClosed,
        annualRate: annualRate ?? this.annualRate,
        stakedAmount: stakedAmount ?? this.stakedAmount,
        availableAmount: availableAmount ?? this.availableAmount,
        pendingAmount: pendingAmount ?? this.pendingAmount,
        roundCloseDate: roundCloseDate ?? this.roundCloseDate,
        extra: extra ?? this.extra,
        clientId: clientId ?? this.clientId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'tonWalletStakingInfo';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
