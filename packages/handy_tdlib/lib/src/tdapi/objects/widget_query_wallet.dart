part of '../tdapi.dart';

/// **WidgetQueryWallet** *(widgetQueryWallet)* - basic class
///
/// Describes the user's TON wallet used in a widget query.
///
/// * [address]: Address of the wallet.
/// * [gramAmount]: Balance of the wallet, in the smallest units of TON Grams.
/// * [publicKey]: Public key of the wallet; may be empty if unknown.
/// * [stateInit]: Serialized StateInit of the wallet contract; must be empty if and only if public_key is empty.
final class WidgetQueryWallet extends TdObject {
  /// **WidgetQueryWallet** *(widgetQueryWallet)* - basic class
  ///
  /// Describes the user's TON wallet used in a widget query.
  ///
  /// * [address]: Address of the wallet.
  /// * [gramAmount]: Balance of the wallet, in the smallest units of TON Grams.
  /// * [publicKey]: Public key of the wallet; may be empty if unknown.
  /// * [stateInit]: Serialized StateInit of the wallet contract; must be empty if and only if public_key is empty.
  const WidgetQueryWallet({
    required this.address,
    required this.gramAmount,
    required this.publicKey,
    required this.stateInit,
  });

  /// Address of the wallet
  final String address;

  /// Balance of the wallet, in the smallest units of TON Grams
  final int gramAmount;

  /// Public key of the wallet; may be empty if unknown
  final String publicKey;

  /// Serialized StateInit of the wallet contract; must be empty if and only if public_key is empty
  final String stateInit;

  /// Parse from a json
  factory WidgetQueryWallet.fromJson(Map<String, dynamic> json) =>
      WidgetQueryWallet(
        address: json['address'],
        gramAmount: json['gram_amount'] is int
            ? json['gram_amount']
            : int.parse(json['gram_amount']),
        publicKey: json['public_key'],
        stateInit: json['state_init'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "address": address,
      "gram_amount": gramAmount,
      "public_key": publicKey,
      "state_init": stateInit,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [address]: Address of the wallet
  /// * [gram_amount]: Balance of the wallet, in the smallest units of TON Grams
  /// * [public_key]: Public key of the wallet; may be empty if unknown
  /// * [state_init]: Serialized StateInit of the wallet contract; must be empty if and only if public_key is empty
  WidgetQueryWallet copyWith({
    String? address,
    int? gramAmount,
    String? publicKey,
    String? stateInit,
  }) =>
      WidgetQueryWallet(
        address: address ?? this.address,
        gramAmount: gramAmount ?? this.gramAmount,
        publicKey: publicKey ?? this.publicKey,
        stateInit: stateInit ?? this.stateInit,
      );

  /// TDLib object type
  static const String defaultObjectId = 'widgetQueryWallet';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
