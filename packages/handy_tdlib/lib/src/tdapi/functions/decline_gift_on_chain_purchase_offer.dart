part of '../tdapi.dart';

/// **DeclineGiftOnChainPurchaseOffer** *(declineGiftOnChainPurchaseOffer)* - TDLib function
///
/// Declines an on-chain gift purchase offer received by the current user. The offer is declined and the buyer is refunded only after the offer is canceled on the TON blockchain.
///
/// * [messageId]: Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000.
///
/// [Ok] is returned on completion.
final class DeclineGiftOnChainPurchaseOffer extends TdFunction {
  /// **DeclineGiftOnChainPurchaseOffer** *(declineGiftOnChainPurchaseOffer)* - TDLib function
  ///
  /// Declines an on-chain gift purchase offer received by the current user. The offer is declined and the buyer is refunded only after the offer is canceled on the TON blockchain.
  ///
  /// * [messageId]: Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000.
  ///
  /// [Ok] is returned on completion.
  const DeclineGiftOnChainPurchaseOffer({
    required this.messageId,
  });

  /// Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
  final int messageId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "message_id": messageId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [message_id]: Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
  DeclineGiftOnChainPurchaseOffer copyWith({
    int? messageId,
  }) =>
      DeclineGiftOnChainPurchaseOffer(
        messageId: messageId ?? this.messageId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'declineGiftOnChainPurchaseOffer';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
