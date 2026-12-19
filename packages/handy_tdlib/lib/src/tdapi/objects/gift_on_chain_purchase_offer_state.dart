part of '../tdapi.dart';

/// **GiftOnChainPurchaseOfferState** *(giftOnChainPurchaseOfferState)* - parent
///
/// Describes state of an on-chain gift purchase offer.
sealed class GiftOnChainPurchaseOfferState extends TdObject {
  /// **GiftOnChainPurchaseOfferState** *(giftOnChainPurchaseOfferState)* - parent
  ///
  /// Describes state of an on-chain gift purchase offer.
  const GiftOnChainPurchaseOfferState();

  /// a GiftOnChainPurchaseOfferState return type can be :
  /// * [GiftOnChainPurchaseOfferStatePending]
  /// * [GiftOnChainPurchaseOfferStateSettled]
  /// * [GiftOnChainPurchaseOfferStateAccepted]
  /// * [GiftOnChainPurchaseOfferStateCanceling]
  /// * [GiftOnChainPurchaseOfferStateDeclined]
  /// * [GiftOnChainPurchaseOfferStateCanceled]
  /// * [GiftOnChainPurchaseOfferStateExpired]
  factory GiftOnChainPurchaseOfferState.fromJson(Map<String, dynamic> json) {
    switch (json["@type"]) {
      case GiftOnChainPurchaseOfferStatePending.defaultObjectId:
        return GiftOnChainPurchaseOfferStatePending.fromJson(json);
      case GiftOnChainPurchaseOfferStateSettled.defaultObjectId:
        return GiftOnChainPurchaseOfferStateSettled.fromJson(json);
      case GiftOnChainPurchaseOfferStateAccepted.defaultObjectId:
        return GiftOnChainPurchaseOfferStateAccepted.fromJson(json);
      case GiftOnChainPurchaseOfferStateCanceling.defaultObjectId:
        return GiftOnChainPurchaseOfferStateCanceling.fromJson(json);
      case GiftOnChainPurchaseOfferStateDeclined.defaultObjectId:
        return GiftOnChainPurchaseOfferStateDeclined.fromJson(json);
      case GiftOnChainPurchaseOfferStateCanceled.defaultObjectId:
        return GiftOnChainPurchaseOfferStateCanceled.fromJson(json);
      case GiftOnChainPurchaseOfferStateExpired.defaultObjectId:
        return GiftOnChainPurchaseOfferStateExpired.fromJson(json);
      default:
        throw FormatException(
          "Unknown object ${json["@type"]} (expected child of GiftOnChainPurchaseOfferState)",
          json,
        );
    }
  }

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson();

  /// Copy instance with no modifications.
  GiftOnChainPurchaseOfferState copyWith();

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainPurchaseOfferState';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **GiftOnChainPurchaseOfferStatePending** *(giftOnChainPurchaseOfferStatePending)* - child of GiftOnChainPurchaseOfferState
///
/// The offer is waiting for a response from the owner of the gift.
final class GiftOnChainPurchaseOfferStatePending
    extends GiftOnChainPurchaseOfferState {
  /// **GiftOnChainPurchaseOfferStatePending** *(giftOnChainPurchaseOfferStatePending)* - child of GiftOnChainPurchaseOfferState
  ///
  /// The offer is waiting for a response from the owner of the gift.
  const GiftOnChainPurchaseOfferStatePending();

  /// Parse from a json
  factory GiftOnChainPurchaseOfferStatePending.fromJson(
          Map<String, dynamic> json) =>
      const GiftOnChainPurchaseOfferStatePending();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  GiftOnChainPurchaseOfferStatePending copyWith() =>
      const GiftOnChainPurchaseOfferStatePending();

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainPurchaseOfferStatePending';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **GiftOnChainPurchaseOfferStateSettled** *(giftOnChainPurchaseOfferStateSettled)* - child of GiftOnChainPurchaseOfferState
///
/// The offer was accepted and executed on the TON blockchain; the gift is being transferred to the buyer.
final class GiftOnChainPurchaseOfferStateSettled
    extends GiftOnChainPurchaseOfferState {
  /// **GiftOnChainPurchaseOfferStateSettled** *(giftOnChainPurchaseOfferStateSettled)* - child of GiftOnChainPurchaseOfferState
  ///
  /// The offer was accepted and executed on the TON blockchain; the gift is being transferred to the buyer.
  const GiftOnChainPurchaseOfferStateSettled();

  /// Parse from a json
  factory GiftOnChainPurchaseOfferStateSettled.fromJson(
          Map<String, dynamic> json) =>
      const GiftOnChainPurchaseOfferStateSettled();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  GiftOnChainPurchaseOfferStateSettled copyWith() =>
      const GiftOnChainPurchaseOfferStateSettled();

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainPurchaseOfferStateSettled';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **GiftOnChainPurchaseOfferStateAccepted** *(giftOnChainPurchaseOfferStateAccepted)* - child of GiftOnChainPurchaseOfferState
///
/// The offer was accepted and the gift was transferred to the TON wallet of the buyer.
final class GiftOnChainPurchaseOfferStateAccepted
    extends GiftOnChainPurchaseOfferState {
  /// **GiftOnChainPurchaseOfferStateAccepted** *(giftOnChainPurchaseOfferStateAccepted)* - child of GiftOnChainPurchaseOfferState
  ///
  /// The offer was accepted and the gift was transferred to the TON wallet of the buyer.
  const GiftOnChainPurchaseOfferStateAccepted();

  /// Parse from a json
  factory GiftOnChainPurchaseOfferStateAccepted.fromJson(
          Map<String, dynamic> json) =>
      const GiftOnChainPurchaseOfferStateAccepted();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  GiftOnChainPurchaseOfferStateAccepted copyWith() =>
      const GiftOnChainPurchaseOfferStateAccepted();

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainPurchaseOfferStateAccepted';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **GiftOnChainPurchaseOfferStateCanceling** *(giftOnChainPurchaseOfferStateCanceling)* - child of GiftOnChainPurchaseOfferState
///
/// The offer is being canceled and the buyer is being refunded.
final class GiftOnChainPurchaseOfferStateCanceling
    extends GiftOnChainPurchaseOfferState {
  /// **GiftOnChainPurchaseOfferStateCanceling** *(giftOnChainPurchaseOfferStateCanceling)* - child of GiftOnChainPurchaseOfferState
  ///
  /// The offer is being canceled and the buyer is being refunded.
  const GiftOnChainPurchaseOfferStateCanceling();

  /// Parse from a json
  factory GiftOnChainPurchaseOfferStateCanceling.fromJson(
          Map<String, dynamic> json) =>
      const GiftOnChainPurchaseOfferStateCanceling();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  GiftOnChainPurchaseOfferStateCanceling copyWith() =>
      const GiftOnChainPurchaseOfferStateCanceling();

  /// TDLib object type
  static const String defaultObjectId =
      'giftOnChainPurchaseOfferStateCanceling';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **GiftOnChainPurchaseOfferStateDeclined** *(giftOnChainPurchaseOfferStateDeclined)* - child of GiftOnChainPurchaseOfferState
///
/// The offer was declined.
///
/// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown.
final class GiftOnChainPurchaseOfferStateDeclined
    extends GiftOnChainPurchaseOfferState {
  /// **GiftOnChainPurchaseOfferStateDeclined** *(giftOnChainPurchaseOfferStateDeclined)* - child of GiftOnChainPurchaseOfferState
  ///
  /// The offer was declined.
  ///
  /// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown.
  const GiftOnChainPurchaseOfferStateDeclined({
    required this.refundAmount,
  });

  /// The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
  final int refundAmount;

  /// Parse from a json
  factory GiftOnChainPurchaseOfferStateDeclined.fromJson(
          Map<String, dynamic> json) =>
      GiftOnChainPurchaseOfferStateDeclined(
        refundAmount: json['refund_amount'] is int
            ? json['refund_amount']
            : int.parse(json['refund_amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "refund_amount": refundAmount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [refund_amount]: The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
  @override
  GiftOnChainPurchaseOfferStateDeclined copyWith({
    int? refundAmount,
  }) =>
      GiftOnChainPurchaseOfferStateDeclined(
        refundAmount: refundAmount ?? this.refundAmount,
      );

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainPurchaseOfferStateDeclined';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **GiftOnChainPurchaseOfferStateCanceled** *(giftOnChainPurchaseOfferStateCanceled)* - child of GiftOnChainPurchaseOfferState
///
/// The offer was canceled.
///
/// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown.
/// * [fineAmount]: The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown.
final class GiftOnChainPurchaseOfferStateCanceled
    extends GiftOnChainPurchaseOfferState {
  /// **GiftOnChainPurchaseOfferStateCanceled** *(giftOnChainPurchaseOfferStateCanceled)* - child of GiftOnChainPurchaseOfferState
  ///
  /// The offer was canceled.
  ///
  /// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown.
  /// * [fineAmount]: The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown.
  const GiftOnChainPurchaseOfferStateCanceled({
    required this.refundAmount,
    required this.fineAmount,
  });

  /// The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
  final int refundAmount;

  /// The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown
  final int fineAmount;

  /// Parse from a json
  factory GiftOnChainPurchaseOfferStateCanceled.fromJson(
          Map<String, dynamic> json) =>
      GiftOnChainPurchaseOfferStateCanceled(
        refundAmount: json['refund_amount'] is int
            ? json['refund_amount']
            : int.parse(json['refund_amount']),
        fineAmount: json['fine_amount'] is int
            ? json['fine_amount']
            : int.parse(json['fine_amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "refund_amount": refundAmount,
      "fine_amount": fineAmount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [refund_amount]: The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
  /// * [fine_amount]: The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown
  @override
  GiftOnChainPurchaseOfferStateCanceled copyWith({
    int? refundAmount,
    int? fineAmount,
  }) =>
      GiftOnChainPurchaseOfferStateCanceled(
        refundAmount: refundAmount ?? this.refundAmount,
        fineAmount: fineAmount ?? this.fineAmount,
      );

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainPurchaseOfferStateCanceled';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **GiftOnChainPurchaseOfferStateExpired** *(giftOnChainPurchaseOfferStateExpired)* - child of GiftOnChainPurchaseOfferState
///
/// The offer has expired and the buyer was refunded.
///
/// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown.
final class GiftOnChainPurchaseOfferStateExpired
    extends GiftOnChainPurchaseOfferState {
  /// **GiftOnChainPurchaseOfferStateExpired** *(giftOnChainPurchaseOfferStateExpired)* - child of GiftOnChainPurchaseOfferState
  ///
  /// The offer has expired and the buyer was refunded.
  ///
  /// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown.
  const GiftOnChainPurchaseOfferStateExpired({
    required this.refundAmount,
  });

  /// The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
  final int refundAmount;

  /// Parse from a json
  factory GiftOnChainPurchaseOfferStateExpired.fromJson(
          Map<String, dynamic> json) =>
      GiftOnChainPurchaseOfferStateExpired(
        refundAmount: json['refund_amount'] is int
            ? json['refund_amount']
            : int.parse(json['refund_amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "refund_amount": refundAmount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [refund_amount]: The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
  @override
  GiftOnChainPurchaseOfferStateExpired copyWith({
    int? refundAmount,
  }) =>
      GiftOnChainPurchaseOfferStateExpired(
        refundAmount: refundAmount ?? this.refundAmount,
      );

  /// TDLib object type
  static const String defaultObjectId = 'giftOnChainPurchaseOfferStateExpired';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
