part of '../tdapi.dart';

/// **TonWalletTransactionType** *(tonWalletTransactionType)* - parent
///
/// Describes type of transaction with a TON wallet.
sealed class TonWalletTransactionType extends TdObject {
  /// **TonWalletTransactionType** *(tonWalletTransactionType)* - parent
  ///
  /// Describes type of transaction with a TON wallet.
  const TonWalletTransactionType();

  /// a TonWalletTransactionType return type can be :
  /// * [TonWalletTransactionTypeOnRampDeposit]
  /// * [TonWalletTransactionTypeTransfer]
  /// * [TonWalletTransactionTypeNftTransfer]
  /// * [TonWalletTransactionTypeTelegramGiftTransfer]
  /// * [TonWalletTransactionTypeTelegramGiftPurchase]
  /// * [TonWalletTransactionTypeTelegramGiftSale]
  /// * [TonWalletTransactionTypeTelegramGiftListing]
  /// * [TonWalletTransactionTypeTelegramGiftDelisting]
  /// * [TonWalletTransactionTypeTelegramGiftOfferCreation]
  /// * [TonWalletTransactionTypeTelegramGiftOfferAcceptance]
  /// * [TonWalletTransactionTypeTelegramGiftOfferCancellation]
  /// * [TonWalletTransactionTypeTelegramGiftOfferDecline]
  /// * [TonWalletTransactionTypeTelegramGiftOfferExpiration]
  /// * [TonWalletTransactionTypeStakingDeposit]
  /// * [TonWalletTransactionTypeStakingWithdrawal]
  /// * [TonWalletTransactionTypeStakingWithdrawalRequest]
  /// * [TonWalletTransactionTypeKeyChange]
  factory TonWalletTransactionType.fromJson(Map<String, dynamic> json) {
    switch (json["@type"]) {
      case TonWalletTransactionTypeOnRampDeposit.defaultObjectId:
        return TonWalletTransactionTypeOnRampDeposit.fromJson(json);
      case TonWalletTransactionTypeTransfer.defaultObjectId:
        return TonWalletTransactionTypeTransfer.fromJson(json);
      case TonWalletTransactionTypeNftTransfer.defaultObjectId:
        return TonWalletTransactionTypeNftTransfer.fromJson(json);
      case TonWalletTransactionTypeTelegramGiftTransfer.defaultObjectId:
        return TonWalletTransactionTypeTelegramGiftTransfer.fromJson(json);
      case TonWalletTransactionTypeTelegramGiftPurchase.defaultObjectId:
        return TonWalletTransactionTypeTelegramGiftPurchase.fromJson(json);
      case TonWalletTransactionTypeTelegramGiftSale.defaultObjectId:
        return TonWalletTransactionTypeTelegramGiftSale.fromJson(json);
      case TonWalletTransactionTypeTelegramGiftListing.defaultObjectId:
        return TonWalletTransactionTypeTelegramGiftListing.fromJson(json);
      case TonWalletTransactionTypeTelegramGiftDelisting.defaultObjectId:
        return TonWalletTransactionTypeTelegramGiftDelisting.fromJson(json);
      case TonWalletTransactionTypeTelegramGiftOfferCreation.defaultObjectId:
        return TonWalletTransactionTypeTelegramGiftOfferCreation.fromJson(json);
      case TonWalletTransactionTypeTelegramGiftOfferAcceptance.defaultObjectId:
        return TonWalletTransactionTypeTelegramGiftOfferAcceptance.fromJson(
            json);
      case TonWalletTransactionTypeTelegramGiftOfferCancellation
            .defaultObjectId:
        return TonWalletTransactionTypeTelegramGiftOfferCancellation.fromJson(
            json);
      case TonWalletTransactionTypeTelegramGiftOfferDecline.defaultObjectId:
        return TonWalletTransactionTypeTelegramGiftOfferDecline.fromJson(json);
      case TonWalletTransactionTypeTelegramGiftOfferExpiration.defaultObjectId:
        return TonWalletTransactionTypeTelegramGiftOfferExpiration.fromJson(
            json);
      case TonWalletTransactionTypeStakingDeposit.defaultObjectId:
        return TonWalletTransactionTypeStakingDeposit.fromJson(json);
      case TonWalletTransactionTypeStakingWithdrawal.defaultObjectId:
        return TonWalletTransactionTypeStakingWithdrawal.fromJson(json);
      case TonWalletTransactionTypeStakingWithdrawalRequest.defaultObjectId:
        return TonWalletTransactionTypeStakingWithdrawalRequest.fromJson(json);
      case TonWalletTransactionTypeKeyChange.defaultObjectId:
        return TonWalletTransactionTypeKeyChange.fromJson(json);
      default:
        throw FormatException(
          "Unknown object ${json["@type"]} (expected child of TonWalletTransactionType)",
          json,
        );
    }
  }

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson();

  /// Copy instance with no modifications.
  TonWalletTransactionType copyWith();

  /// TDLib object type
  static const String defaultObjectId = 'tonWalletTransactionType';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeOnRampDeposit** *(tonWalletTransactionTypeOnRampDeposit)* - child of TonWalletTransactionType
///
/// The transaction is a deposit from an on-ramp provider.
///
/// * [amount]: The received amount, in the smallest units of TON Grams.
/// * [providerName]: Name of the on-ramp provider.
final class TonWalletTransactionTypeOnRampDeposit
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeOnRampDeposit** *(tonWalletTransactionTypeOnRampDeposit)* - child of TonWalletTransactionType
  ///
  /// The transaction is a deposit from an on-ramp provider.
  ///
  /// * [amount]: The received amount, in the smallest units of TON Grams.
  /// * [providerName]: Name of the on-ramp provider.
  const TonWalletTransactionTypeOnRampDeposit({
    required this.amount,
    required this.providerName,
  });

  /// The received amount, in the smallest units of TON Grams
  final int amount;

  /// Name of the on-ramp provider
  final String providerName;

  /// Parse from a json
  factory TonWalletTransactionTypeOnRampDeposit.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeOnRampDeposit(
        amount:
            json['amount'] is int ? json['amount'] : int.parse(json['amount']),
        providerName: json['provider_name'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "amount": amount,
      "provider_name": providerName,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [amount]: The received amount, in the smallest units of TON Grams
  /// * [provider_name]: Name of the on-ramp provider
  @override
  TonWalletTransactionTypeOnRampDeposit copyWith({
    int? amount,
    String? providerName,
  }) =>
      TonWalletTransactionTypeOnRampDeposit(
        amount: amount ?? this.amount,
        providerName: providerName ?? this.providerName,
      );

  /// TDLib object type
  static const String defaultObjectId = 'tonWalletTransactionTypeOnRampDeposit';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTransfer** *(tonWalletTransactionTypeTransfer)* - child of TonWalletTransactionType
///
/// A transfer of TON Grams to or from the wallet.
///
/// * [amount]: The received amount, in the smallest units of TON Grams; negative for outgoing transactions.
/// * [isGasless]: True, if the fee was paid by Telegram.
/// * [comment]: Comment added to the transaction.
/// * [isCommentEncrypted]: True, if the comment is encrypted and must be decrypted using the user's private key.
final class TonWalletTransactionTypeTransfer extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTransfer** *(tonWalletTransactionTypeTransfer)* - child of TonWalletTransactionType
  ///
  /// A transfer of TON Grams to or from the wallet.
  ///
  /// * [amount]: The received amount, in the smallest units of TON Grams; negative for outgoing transactions.
  /// * [isGasless]: True, if the fee was paid by Telegram.
  /// * [comment]: Comment added to the transaction.
  /// * [isCommentEncrypted]: True, if the comment is encrypted and must be decrypted using the user's private key.
  const TonWalletTransactionTypeTransfer({
    required this.amount,
    required this.isGasless,
    required this.comment,
    required this.isCommentEncrypted,
  });

  /// The received amount, in the smallest units of TON Grams; negative for outgoing transactions
  final int amount;

  /// True, if the fee was paid by Telegram
  final bool isGasless;

  /// Comment added to the transaction
  final String comment;

  /// True, if the comment is encrypted and must be decrypted using the user's private key
  final bool isCommentEncrypted;

  /// Parse from a json
  factory TonWalletTransactionTypeTransfer.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTransfer(
        amount:
            json['amount'] is int ? json['amount'] : int.parse(json['amount']),
        isGasless: json['is_gasless'],
        comment: json['comment'],
        isCommentEncrypted: json['is_comment_encrypted'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "amount": amount,
      "is_gasless": isGasless,
      "comment": comment,
      "is_comment_encrypted": isCommentEncrypted,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [amount]: The received amount, in the smallest units of TON Grams; negative for outgoing transactions
  /// * [is_gasless]: True, if the fee was paid by Telegram
  /// * [comment]: Comment added to the transaction
  /// * [is_comment_encrypted]: True, if the comment is encrypted and must be decrypted using the user's private key
  @override
  TonWalletTransactionTypeTransfer copyWith({
    int? amount,
    bool? isGasless,
    String? comment,
    bool? isCommentEncrypted,
  }) =>
      TonWalletTransactionTypeTransfer(
        amount: amount ?? this.amount,
        isGasless: isGasless ?? this.isGasless,
        comment: comment ?? this.comment,
        isCommentEncrypted: isCommentEncrypted ?? this.isCommentEncrypted,
      );

  /// TDLib object type
  static const String defaultObjectId = 'tonWalletTransactionTypeTransfer';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeNftTransfer** *(tonWalletTransactionTypeNftTransfer)* - child of TonWalletTransactionType
///
/// A transfer of a TON NFT to or from the wallet.
///
/// * [nft]: The transferred NFT.
/// * [isOutgoing]: True, if the transfer is outgoing.
/// * [comment]: Comment added to the transaction.
/// * [isCommentEncrypted]: True, if the comment is encrypted and must be decrypted using the user's private key.
final class TonWalletTransactionTypeNftTransfer
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeNftTransfer** *(tonWalletTransactionTypeNftTransfer)* - child of TonWalletTransactionType
  ///
  /// A transfer of a TON NFT to or from the wallet.
  ///
  /// * [nft]: The transferred NFT.
  /// * [isOutgoing]: True, if the transfer is outgoing.
  /// * [comment]: Comment added to the transaction.
  /// * [isCommentEncrypted]: True, if the comment is encrypted and must be decrypted using the user's private key.
  const TonWalletTransactionTypeNftTransfer({
    required this.nft,
    required this.isOutgoing,
    required this.comment,
    required this.isCommentEncrypted,
  });

  /// The transferred NFT
  final TonNft nft;

  /// True, if the transfer is outgoing
  final bool isOutgoing;

  /// Comment added to the transaction
  final String comment;

  /// True, if the comment is encrypted and must be decrypted using the user's private key
  final bool isCommentEncrypted;

  /// Parse from a json
  factory TonWalletTransactionTypeNftTransfer.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeNftTransfer(
        nft: TonNft.fromJson(json['nft']),
        isOutgoing: json['is_outgoing'],
        comment: json['comment'],
        isCommentEncrypted: json['is_comment_encrypted'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft": nft.toJson(),
      "is_outgoing": isOutgoing,
      "comment": comment,
      "is_comment_encrypted": isCommentEncrypted,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The transferred NFT
  /// * [is_outgoing]: True, if the transfer is outgoing
  /// * [comment]: Comment added to the transaction
  /// * [is_comment_encrypted]: True, if the comment is encrypted and must be decrypted using the user's private key
  @override
  TonWalletTransactionTypeNftTransfer copyWith({
    TonNft? nft,
    bool? isOutgoing,
    String? comment,
    bool? isCommentEncrypted,
  }) =>
      TonWalletTransactionTypeNftTransfer(
        nft: nft ?? this.nft,
        isOutgoing: isOutgoing ?? this.isOutgoing,
        comment: comment ?? this.comment,
        isCommentEncrypted: isCommentEncrypted ?? this.isCommentEncrypted,
      );

  /// TDLib object type
  static const String defaultObjectId = 'tonWalletTransactionTypeNftTransfer';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTelegramGiftTransfer** *(tonWalletTransactionTypeTelegramGiftTransfer)* - child of TonWalletTransactionType
///
/// A Telegram gift was minted as a TON NFT directly to the wallet, or a minted gift was linked to or unlinked from a Telegram account.. Information about the other user isn't available.
///
/// * [nft]: The minted or transferred NFT.
/// * [isOutgoing]: True, if the transfer is from the wallet to Telegram.
/// * [isSaved]: True, if the gift was displayed on the current user's profile page before or after the transfer.
final class TonWalletTransactionTypeTelegramGiftTransfer
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTelegramGiftTransfer** *(tonWalletTransactionTypeTelegramGiftTransfer)* - child of TonWalletTransactionType
  ///
  /// A Telegram gift was minted as a TON NFT directly to the wallet, or a minted gift was linked to or unlinked from a Telegram account.. Information about the other user isn't available.
  ///
  /// * [nft]: The minted or transferred NFT.
  /// * [isOutgoing]: True, if the transfer is from the wallet to Telegram.
  /// * [isSaved]: True, if the gift was displayed on the current user's profile page before or after the transfer.
  const TonWalletTransactionTypeTelegramGiftTransfer({
    required this.nft,
    required this.isOutgoing,
    required this.isSaved,
  });

  /// The minted or transferred NFT
  final TonNft nft;

  /// True, if the transfer is from the wallet to Telegram
  final bool isOutgoing;

  /// True, if the gift was displayed on the current user's profile page before or after the transfer
  final bool isSaved;

  /// Parse from a json
  factory TonWalletTransactionTypeTelegramGiftTransfer.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTelegramGiftTransfer(
        nft: TonNft.fromJson(json['nft']),
        isOutgoing: json['is_outgoing'],
        isSaved: json['is_saved'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft": nft.toJson(),
      "is_outgoing": isOutgoing,
      "is_saved": isSaved,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The minted or transferred NFT
  /// * [is_outgoing]: True, if the transfer is from the wallet to Telegram
  /// * [is_saved]: True, if the gift was displayed on the current user's profile page before or after the transfer
  @override
  TonWalletTransactionTypeTelegramGiftTransfer copyWith({
    TonNft? nft,
    bool? isOutgoing,
    bool? isSaved,
  }) =>
      TonWalletTransactionTypeTelegramGiftTransfer(
        nft: nft ?? this.nft,
        isOutgoing: isOutgoing ?? this.isOutgoing,
        isSaved: isSaved ?? this.isSaved,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeTelegramGiftTransfer';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTelegramGiftPurchase** *(tonWalletTransactionTypeTelegramGiftPurchase)* - child of TonWalletTransactionType
///
/// A Telegram gift was bought on the TON blockchain.
///
/// * [nft]: The bought NFT; may be null if unknown *(optional)*.
/// * [amount]: The amount paid for the gift, in the smallest units of TON Grams; always negative.
final class TonWalletTransactionTypeTelegramGiftPurchase
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTelegramGiftPurchase** *(tonWalletTransactionTypeTelegramGiftPurchase)* - child of TonWalletTransactionType
  ///
  /// A Telegram gift was bought on the TON blockchain.
  ///
  /// * [nft]: The bought NFT; may be null if unknown *(optional)*.
  /// * [amount]: The amount paid for the gift, in the smallest units of TON Grams; always negative.
  const TonWalletTransactionTypeTelegramGiftPurchase({
    this.nft,
    required this.amount,
  });

  /// The bought NFT; may be null if unknown
  final TonNft? nft;

  /// The amount paid for the gift, in the smallest units of TON Grams; always negative
  final int amount;

  /// Parse from a json
  factory TonWalletTransactionTypeTelegramGiftPurchase.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTelegramGiftPurchase(
        nft: json['nft'] == null ? null : TonNft.fromJson(json['nft']),
        amount:
            json['amount'] is int ? json['amount'] : int.parse(json['amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft": nft?.toJson(),
      "amount": amount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The bought NFT; may be null if unknown
  /// * [amount]: The amount paid for the gift, in the smallest units of TON Grams; always negative
  @override
  TonWalletTransactionTypeTelegramGiftPurchase copyWith({
    TonNft? nft,
    int? amount,
  }) =>
      TonWalletTransactionTypeTelegramGiftPurchase(
        nft: nft ?? this.nft,
        amount: amount ?? this.amount,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeTelegramGiftPurchase';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTelegramGiftSale** *(tonWalletTransactionTypeTelegramGiftSale)* - child of TonWalletTransactionType
///
/// A Telegram gift was sold on the TON blockchain.
///
/// * [nft]: The sold NFT; may be null if unknown *(optional)*.
/// * [amount]: The amount received for the gift, in the smallest units of TON Grams.
final class TonWalletTransactionTypeTelegramGiftSale
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTelegramGiftSale** *(tonWalletTransactionTypeTelegramGiftSale)* - child of TonWalletTransactionType
  ///
  /// A Telegram gift was sold on the TON blockchain.
  ///
  /// * [nft]: The sold NFT; may be null if unknown *(optional)*.
  /// * [amount]: The amount received for the gift, in the smallest units of TON Grams.
  const TonWalletTransactionTypeTelegramGiftSale({
    this.nft,
    required this.amount,
  });

  /// The sold NFT; may be null if unknown
  final TonNft? nft;

  /// The amount received for the gift, in the smallest units of TON Grams
  final int amount;

  /// Parse from a json
  factory TonWalletTransactionTypeTelegramGiftSale.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTelegramGiftSale(
        nft: json['nft'] == null ? null : TonNft.fromJson(json['nft']),
        amount:
            json['amount'] is int ? json['amount'] : int.parse(json['amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft": nft?.toJson(),
      "amount": amount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The sold NFT; may be null if unknown
  /// * [amount]: The amount received for the gift, in the smallest units of TON Grams
  @override
  TonWalletTransactionTypeTelegramGiftSale copyWith({
    TonNft? nft,
    int? amount,
  }) =>
      TonWalletTransactionTypeTelegramGiftSale(
        nft: nft ?? this.nft,
        amount: amount ?? this.amount,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeTelegramGiftSale';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTelegramGiftListing** *(tonWalletTransactionTypeTelegramGiftListing)* - child of TonWalletTransactionType
///
/// A Telegram gift was put up for sale on the TON blockchain or its price was changed.
///
/// * [nft]: The NFT put up for sale; may be null if unknown *(optional)*.
/// * [oldPrice]: The previous price of the gift, in the smallest units of TON Grams; 0 if the gift wasn't on sale before.
/// * [price]: The new price of the gift, in the smallest units of TON Grams.
/// * [amount]: The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions.
final class TonWalletTransactionTypeTelegramGiftListing
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTelegramGiftListing** *(tonWalletTransactionTypeTelegramGiftListing)* - child of TonWalletTransactionType
  ///
  /// A Telegram gift was put up for sale on the TON blockchain or its price was changed.
  ///
  /// * [nft]: The NFT put up for sale; may be null if unknown *(optional)*.
  /// * [oldPrice]: The previous price of the gift, in the smallest units of TON Grams; 0 if the gift wasn't on sale before.
  /// * [price]: The new price of the gift, in the smallest units of TON Grams.
  /// * [amount]: The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions.
  const TonWalletTransactionTypeTelegramGiftListing({
    this.nft,
    required this.oldPrice,
    required this.price,
    required this.amount,
  });

  /// The NFT put up for sale; may be null if unknown
  final TonNft? nft;

  /// The previous price of the gift, in the smallest units of TON Grams; 0 if the gift wasn't on sale before
  final int oldPrice;

  /// The new price of the gift, in the smallest units of TON Grams
  final int price;

  /// The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions
  final int amount;

  /// Parse from a json
  factory TonWalletTransactionTypeTelegramGiftListing.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTelegramGiftListing(
        nft: json['nft'] == null ? null : TonNft.fromJson(json['nft']),
        oldPrice: json['old_price'] is int
            ? json['old_price']
            : int.parse(json['old_price']),
        price: json['price'] is int ? json['price'] : int.parse(json['price']),
        amount:
            json['amount'] is int ? json['amount'] : int.parse(json['amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft": nft?.toJson(),
      "old_price": oldPrice,
      "price": price,
      "amount": amount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The NFT put up for sale; may be null if unknown
  /// * [old_price]: The previous price of the gift, in the smallest units of TON Grams; 0 if the gift wasn't on sale before
  /// * [price]: The new price of the gift, in the smallest units of TON Grams
  /// * [amount]: The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions
  @override
  TonWalletTransactionTypeTelegramGiftListing copyWith({
    TonNft? nft,
    int? oldPrice,
    int? price,
    int? amount,
  }) =>
      TonWalletTransactionTypeTelegramGiftListing(
        nft: nft ?? this.nft,
        oldPrice: oldPrice ?? this.oldPrice,
        price: price ?? this.price,
        amount: amount ?? this.amount,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeTelegramGiftListing';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTelegramGiftDelisting** *(tonWalletTransactionTypeTelegramGiftDelisting)* - child of TonWalletTransactionType
///
/// A Telegram gift was removed from sale on the TON blockchain.
///
/// * [nft]: The NFT removed from sale; may be null if unknown *(optional)*.
/// * [amount]: The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions.
final class TonWalletTransactionTypeTelegramGiftDelisting
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTelegramGiftDelisting** *(tonWalletTransactionTypeTelegramGiftDelisting)* - child of TonWalletTransactionType
  ///
  /// A Telegram gift was removed from sale on the TON blockchain.
  ///
  /// * [nft]: The NFT removed from sale; may be null if unknown *(optional)*.
  /// * [amount]: The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions.
  const TonWalletTransactionTypeTelegramGiftDelisting({
    this.nft,
    required this.amount,
  });

  /// The NFT removed from sale; may be null if unknown
  final TonNft? nft;

  /// The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions
  final int amount;

  /// Parse from a json
  factory TonWalletTransactionTypeTelegramGiftDelisting.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTelegramGiftDelisting(
        nft: json['nft'] == null ? null : TonNft.fromJson(json['nft']),
        amount:
            json['amount'] is int ? json['amount'] : int.parse(json['amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft": nft?.toJson(),
      "amount": amount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The NFT removed from sale; may be null if unknown
  /// * [amount]: The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions
  @override
  TonWalletTransactionTypeTelegramGiftDelisting copyWith({
    TonNft? nft,
    int? amount,
  }) =>
      TonWalletTransactionTypeTelegramGiftDelisting(
        nft: nft ?? this.nft,
        amount: amount ?? this.amount,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeTelegramGiftDelisting';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTelegramGiftOfferCreation** *(tonWalletTransactionTypeTelegramGiftOfferCreation)* - child of TonWalletTransactionType
///
/// An offer to buy a Telegram gift was created on the TON blockchain and the funds were placed in escrow.
///
/// * [nft]: The NFT for which the offer was created; may be null if unknown *(optional)*.
/// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer.
/// * [counterpartyAddress]: Address of the seller on the TON blockchain; may be empty if unknown.
/// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams.
/// * [amount]: The total amount placed in escrow, including the price, the service fee, and the rent and execution fees, in the smallest units of TON Grams.
/// * [serviceFeeAmount]: The service fee for the offer, in the smallest units of TON Grams; included in amount.
/// * [expirationDate]: Point in time (Unix timestamp) when the offer expires; 0 if unknown.
final class TonWalletTransactionTypeTelegramGiftOfferCreation
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTelegramGiftOfferCreation** *(tonWalletTransactionTypeTelegramGiftOfferCreation)* - child of TonWalletTransactionType
  ///
  /// An offer to buy a Telegram gift was created on the TON blockchain and the funds were placed in escrow.
  ///
  /// * [nft]: The NFT for which the offer was created; may be null if unknown *(optional)*.
  /// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer.
  /// * [counterpartyAddress]: Address of the seller on the TON blockchain; may be empty if unknown.
  /// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams.
  /// * [amount]: The total amount placed in escrow, including the price, the service fee, and the rent and execution fees, in the smallest units of TON Grams.
  /// * [serviceFeeAmount]: The service fee for the offer, in the smallest units of TON Grams; included in amount.
  /// * [expirationDate]: Point in time (Unix timestamp) when the offer expires; 0 if unknown.
  const TonWalletTransactionTypeTelegramGiftOfferCreation({
    this.nft,
    required this.offerAddress,
    required this.counterpartyAddress,
    required this.price,
    required this.amount,
    required this.serviceFeeAmount,
    required this.expirationDate,
  });

  /// The NFT for which the offer was created; may be null if unknown
  final TonNft? nft;

  /// Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
  final String offerAddress;

  /// Address of the seller on the TON blockchain; may be empty if unknown
  final String counterpartyAddress;

  /// The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams
  final int price;

  /// The total amount placed in escrow, including the price, the service fee, and the rent and execution fees, in the smallest units of TON Grams
  final int amount;

  /// The service fee for the offer, in the smallest units of TON Grams; included in amount
  final int serviceFeeAmount;

  /// Point in time (Unix timestamp) when the offer expires; 0 if unknown
  final int expirationDate;

  /// Parse from a json
  factory TonWalletTransactionTypeTelegramGiftOfferCreation.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTelegramGiftOfferCreation(
        nft: json['nft'] == null ? null : TonNft.fromJson(json['nft']),
        offerAddress: json['offer_address'],
        counterpartyAddress: json['counterparty_address'],
        price: json['price'] is int ? json['price'] : int.parse(json['price']),
        amount:
            json['amount'] is int ? json['amount'] : int.parse(json['amount']),
        serviceFeeAmount: json['service_fee_amount'] is int
            ? json['service_fee_amount']
            : int.parse(json['service_fee_amount']),
        expirationDate: json['expiration_date'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft": nft?.toJson(),
      "offer_address": offerAddress,
      "counterparty_address": counterpartyAddress,
      "price": price,
      "amount": amount,
      "service_fee_amount": serviceFeeAmount,
      "expiration_date": expirationDate,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The NFT for which the offer was created; may be null if unknown
  /// * [offer_address]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
  /// * [counterparty_address]: Address of the seller on the TON blockchain; may be empty if unknown
  /// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams
  /// * [amount]: The total amount placed in escrow, including the price, the service fee, and the rent and execution fees, in the smallest units of TON Grams
  /// * [service_fee_amount]: The service fee for the offer, in the smallest units of TON Grams; included in amount
  /// * [expiration_date]: Point in time (Unix timestamp) when the offer expires; 0 if unknown
  @override
  TonWalletTransactionTypeTelegramGiftOfferCreation copyWith({
    TonNft? nft,
    String? offerAddress,
    String? counterpartyAddress,
    int? price,
    int? amount,
    int? serviceFeeAmount,
    int? expirationDate,
  }) =>
      TonWalletTransactionTypeTelegramGiftOfferCreation(
        nft: nft ?? this.nft,
        offerAddress: offerAddress ?? this.offerAddress,
        counterpartyAddress: counterpartyAddress ?? this.counterpartyAddress,
        price: price ?? this.price,
        amount: amount ?? this.amount,
        serviceFeeAmount: serviceFeeAmount ?? this.serviceFeeAmount,
        expirationDate: expirationDate ?? this.expirationDate,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeTelegramGiftOfferCreation';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTelegramGiftOfferAcceptance** *(tonWalletTransactionTypeTelegramGiftOfferAcceptance)* - child of TonWalletTransactionType
///
/// An offer to buy a Telegram gift was accepted on the TON blockchain. The buyer received the NFT and the seller received the price.
///
/// * [nft]: The NFT for which the offer was created; may be null if unknown *(optional)*.
/// * [isBuyer]: True, if the current user is the buyer of the NFT; otherwise, the current user is the seller of the NFT.
/// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer.
/// * [counterpartyAddress]: Address of the other party on the TON blockchain: the seller for the buyer and the buyer for the seller.
/// * [price]: The price of the NFT without the service fee and blockchain fees, in the smallest units of TON Grams.
/// * [serviceFeeAmount]: The service fee for the offer, in the smallest units of TON Grams.
final class TonWalletTransactionTypeTelegramGiftOfferAcceptance
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTelegramGiftOfferAcceptance** *(tonWalletTransactionTypeTelegramGiftOfferAcceptance)* - child of TonWalletTransactionType
  ///
  /// An offer to buy a Telegram gift was accepted on the TON blockchain. The buyer received the NFT and the seller received the price.
  ///
  /// * [nft]: The NFT for which the offer was created; may be null if unknown *(optional)*.
  /// * [isBuyer]: True, if the current user is the buyer of the NFT; otherwise, the current user is the seller of the NFT.
  /// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer.
  /// * [counterpartyAddress]: Address of the other party on the TON blockchain: the seller for the buyer and the buyer for the seller.
  /// * [price]: The price of the NFT without the service fee and blockchain fees, in the smallest units of TON Grams.
  /// * [serviceFeeAmount]: The service fee for the offer, in the smallest units of TON Grams.
  const TonWalletTransactionTypeTelegramGiftOfferAcceptance({
    this.nft,
    required this.isBuyer,
    required this.offerAddress,
    required this.counterpartyAddress,
    required this.price,
    required this.serviceFeeAmount,
  });

  /// The NFT for which the offer was created; may be null if unknown
  final TonNft? nft;

  /// True, if the current user is the buyer of the NFT; otherwise, the current user is the seller of the NFT
  final bool isBuyer;

  /// Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
  final String offerAddress;

  /// Address of the other party on the TON blockchain: the seller for the buyer and the buyer for the seller
  final String counterpartyAddress;

  /// The price of the NFT without the service fee and blockchain fees, in the smallest units of TON Grams
  final int price;

  /// The service fee for the offer, in the smallest units of TON Grams
  final int serviceFeeAmount;

  /// Parse from a json
  factory TonWalletTransactionTypeTelegramGiftOfferAcceptance.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTelegramGiftOfferAcceptance(
        nft: json['nft'] == null ? null : TonNft.fromJson(json['nft']),
        isBuyer: json['is_buyer'],
        offerAddress: json['offer_address'],
        counterpartyAddress: json['counterparty_address'],
        price: json['price'] is int ? json['price'] : int.parse(json['price']),
        serviceFeeAmount: json['service_fee_amount'] is int
            ? json['service_fee_amount']
            : int.parse(json['service_fee_amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft": nft?.toJson(),
      "is_buyer": isBuyer,
      "offer_address": offerAddress,
      "counterparty_address": counterpartyAddress,
      "price": price,
      "service_fee_amount": serviceFeeAmount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The NFT for which the offer was created; may be null if unknown
  /// * [is_buyer]: True, if the current user is the buyer of the NFT; otherwise, the current user is the seller of the NFT
  /// * [offer_address]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
  /// * [counterparty_address]: Address of the other party on the TON blockchain: the seller for the buyer and the buyer for the seller
  /// * [price]: The price of the NFT without the service fee and blockchain fees, in the smallest units of TON Grams
  /// * [service_fee_amount]: The service fee for the offer, in the smallest units of TON Grams
  @override
  TonWalletTransactionTypeTelegramGiftOfferAcceptance copyWith({
    TonNft? nft,
    bool? isBuyer,
    String? offerAddress,
    String? counterpartyAddress,
    int? price,
    int? serviceFeeAmount,
  }) =>
      TonWalletTransactionTypeTelegramGiftOfferAcceptance(
        nft: nft ?? this.nft,
        isBuyer: isBuyer ?? this.isBuyer,
        offerAddress: offerAddress ?? this.offerAddress,
        counterpartyAddress: counterpartyAddress ?? this.counterpartyAddress,
        price: price ?? this.price,
        serviceFeeAmount: serviceFeeAmount ?? this.serviceFeeAmount,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeTelegramGiftOfferAcceptance';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTelegramGiftOfferCancellation** *(tonWalletTransactionTypeTelegramGiftOfferCancellation)* - child of TonWalletTransactionType
///
/// An offer to buy a Telegram gift was canceled by the buyer on the TON blockchain.
///
/// * [nft]: The NFT for which the offer was created; may be null if unknown *(optional)*.
/// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer.
/// * [counterpartyAddress]: Address of the seller on the TON blockchain; may be empty if unknown.
/// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown.
/// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams.
/// * [fineAmount]: The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown.
final class TonWalletTransactionTypeTelegramGiftOfferCancellation
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTelegramGiftOfferCancellation** *(tonWalletTransactionTypeTelegramGiftOfferCancellation)* - child of TonWalletTransactionType
  ///
  /// An offer to buy a Telegram gift was canceled by the buyer on the TON blockchain.
  ///
  /// * [nft]: The NFT for which the offer was created; may be null if unknown *(optional)*.
  /// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer.
  /// * [counterpartyAddress]: Address of the seller on the TON blockchain; may be empty if unknown.
  /// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown.
  /// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams.
  /// * [fineAmount]: The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown.
  const TonWalletTransactionTypeTelegramGiftOfferCancellation({
    this.nft,
    required this.offerAddress,
    required this.counterpartyAddress,
    required this.price,
    required this.refundAmount,
    required this.fineAmount,
  });

  /// The NFT for which the offer was created; may be null if unknown
  final TonNft? nft;

  /// Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
  final String offerAddress;

  /// Address of the seller on the TON blockchain; may be empty if unknown
  final String counterpartyAddress;

  /// The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
  final int price;

  /// The amount returned to the buyer, in the smallest units of TON Grams
  final int refundAmount;

  /// The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown
  final int fineAmount;

  /// Parse from a json
  factory TonWalletTransactionTypeTelegramGiftOfferCancellation.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTelegramGiftOfferCancellation(
        nft: json['nft'] == null ? null : TonNft.fromJson(json['nft']),
        offerAddress: json['offer_address'],
        counterpartyAddress: json['counterparty_address'],
        price: json['price'] is int ? json['price'] : int.parse(json['price']),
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
      "nft": nft?.toJson(),
      "offer_address": offerAddress,
      "counterparty_address": counterpartyAddress,
      "price": price,
      "refund_amount": refundAmount,
      "fine_amount": fineAmount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The NFT for which the offer was created; may be null if unknown
  /// * [offer_address]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
  /// * [counterparty_address]: Address of the seller on the TON blockchain; may be empty if unknown
  /// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
  /// * [refund_amount]: The amount returned to the buyer, in the smallest units of TON Grams
  /// * [fine_amount]: The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown
  @override
  TonWalletTransactionTypeTelegramGiftOfferCancellation copyWith({
    TonNft? nft,
    String? offerAddress,
    String? counterpartyAddress,
    int? price,
    int? refundAmount,
    int? fineAmount,
  }) =>
      TonWalletTransactionTypeTelegramGiftOfferCancellation(
        nft: nft ?? this.nft,
        offerAddress: offerAddress ?? this.offerAddress,
        counterpartyAddress: counterpartyAddress ?? this.counterpartyAddress,
        price: price ?? this.price,
        refundAmount: refundAmount ?? this.refundAmount,
        fineAmount: fineAmount ?? this.fineAmount,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeTelegramGiftOfferCancellation';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTelegramGiftOfferDecline** *(tonWalletTransactionTypeTelegramGiftOfferDecline)* - child of TonWalletTransactionType
///
/// An offer to buy a Telegram gift was declined by the owner of the NFT or canceled by Telegram on the TON blockchain.
///
/// * [nft]: The NFT for which the offer was created; may be null if unknown *(optional)*.
/// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer.
/// * [counterpartyAddress]: Address of the seller on the TON blockchain; may be empty if unknown.
/// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown.
/// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams.
final class TonWalletTransactionTypeTelegramGiftOfferDecline
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTelegramGiftOfferDecline** *(tonWalletTransactionTypeTelegramGiftOfferDecline)* - child of TonWalletTransactionType
  ///
  /// An offer to buy a Telegram gift was declined by the owner of the NFT or canceled by Telegram on the TON blockchain.
  ///
  /// * [nft]: The NFT for which the offer was created; may be null if unknown *(optional)*.
  /// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer.
  /// * [counterpartyAddress]: Address of the seller on the TON blockchain; may be empty if unknown.
  /// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown.
  /// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams.
  const TonWalletTransactionTypeTelegramGiftOfferDecline({
    this.nft,
    required this.offerAddress,
    required this.counterpartyAddress,
    required this.price,
    required this.refundAmount,
  });

  /// The NFT for which the offer was created; may be null if unknown
  final TonNft? nft;

  /// Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
  final String offerAddress;

  /// Address of the seller on the TON blockchain; may be empty if unknown
  final String counterpartyAddress;

  /// The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
  final int price;

  /// The amount returned to the buyer, in the smallest units of TON Grams
  final int refundAmount;

  /// Parse from a json
  factory TonWalletTransactionTypeTelegramGiftOfferDecline.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTelegramGiftOfferDecline(
        nft: json['nft'] == null ? null : TonNft.fromJson(json['nft']),
        offerAddress: json['offer_address'],
        counterpartyAddress: json['counterparty_address'],
        price: json['price'] is int ? json['price'] : int.parse(json['price']),
        refundAmount: json['refund_amount'] is int
            ? json['refund_amount']
            : int.parse(json['refund_amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft": nft?.toJson(),
      "offer_address": offerAddress,
      "counterparty_address": counterpartyAddress,
      "price": price,
      "refund_amount": refundAmount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The NFT for which the offer was created; may be null if unknown
  /// * [offer_address]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
  /// * [counterparty_address]: Address of the seller on the TON blockchain; may be empty if unknown
  /// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
  /// * [refund_amount]: The amount returned to the buyer, in the smallest units of TON Grams
  @override
  TonWalletTransactionTypeTelegramGiftOfferDecline copyWith({
    TonNft? nft,
    String? offerAddress,
    String? counterpartyAddress,
    int? price,
    int? refundAmount,
  }) =>
      TonWalletTransactionTypeTelegramGiftOfferDecline(
        nft: nft ?? this.nft,
        offerAddress: offerAddress ?? this.offerAddress,
        counterpartyAddress: counterpartyAddress ?? this.counterpartyAddress,
        price: price ?? this.price,
        refundAmount: refundAmount ?? this.refundAmount,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeTelegramGiftOfferDecline';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeTelegramGiftOfferExpiration** *(tonWalletTransactionTypeTelegramGiftOfferExpiration)* - child of TonWalletTransactionType
///
/// An offer to buy a Telegram gift has expired on the TON blockchain.
///
/// * [nft]: The NFT for which the offer was created; may be null if unknown *(optional)*.
/// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer.
/// * [counterpartyAddress]: Address of the seller on the TON blockchain; may be empty if unknown.
/// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown.
/// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams.
final class TonWalletTransactionTypeTelegramGiftOfferExpiration
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeTelegramGiftOfferExpiration** *(tonWalletTransactionTypeTelegramGiftOfferExpiration)* - child of TonWalletTransactionType
  ///
  /// An offer to buy a Telegram gift has expired on the TON blockchain.
  ///
  /// * [nft]: The NFT for which the offer was created; may be null if unknown *(optional)*.
  /// * [offerAddress]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer.
  /// * [counterpartyAddress]: Address of the seller on the TON blockchain; may be empty if unknown.
  /// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown.
  /// * [refundAmount]: The amount returned to the buyer, in the smallest units of TON Grams.
  const TonWalletTransactionTypeTelegramGiftOfferExpiration({
    this.nft,
    required this.offerAddress,
    required this.counterpartyAddress,
    required this.price,
    required this.refundAmount,
  });

  /// The NFT for which the offer was created; may be null if unknown
  final TonNft? nft;

  /// Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
  final String offerAddress;

  /// Address of the seller on the TON blockchain; may be empty if unknown
  final String counterpartyAddress;

  /// The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
  final int price;

  /// The amount returned to the buyer, in the smallest units of TON Grams
  final int refundAmount;

  /// Parse from a json
  factory TonWalletTransactionTypeTelegramGiftOfferExpiration.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeTelegramGiftOfferExpiration(
        nft: json['nft'] == null ? null : TonNft.fromJson(json['nft']),
        offerAddress: json['offer_address'],
        counterpartyAddress: json['counterparty_address'],
        price: json['price'] is int ? json['price'] : int.parse(json['price']),
        refundAmount: json['refund_amount'] is int
            ? json['refund_amount']
            : int.parse(json['refund_amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "nft": nft?.toJson(),
      "offer_address": offerAddress,
      "counterparty_address": counterpartyAddress,
      "price": price,
      "refund_amount": refundAmount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [nft]: The NFT for which the offer was created; may be null if unknown
  /// * [offer_address]: Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
  /// * [counterparty_address]: Address of the seller on the TON blockchain; may be empty if unknown
  /// * [price]: The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
  /// * [refund_amount]: The amount returned to the buyer, in the smallest units of TON Grams
  @override
  TonWalletTransactionTypeTelegramGiftOfferExpiration copyWith({
    TonNft? nft,
    String? offerAddress,
    String? counterpartyAddress,
    int? price,
    int? refundAmount,
  }) =>
      TonWalletTransactionTypeTelegramGiftOfferExpiration(
        nft: nft ?? this.nft,
        offerAddress: offerAddress ?? this.offerAddress,
        counterpartyAddress: counterpartyAddress ?? this.counterpartyAddress,
        price: price ?? this.price,
        refundAmount: refundAmount ?? this.refundAmount,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeTelegramGiftOfferExpiration';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeStakingDeposit** *(tonWalletTransactionTypeStakingDeposit)* - child of TonWalletTransactionType
///
/// TON Grams were deposited for staking.
///
/// * [amount]: The deposited amount, in the smallest units of TON Grams; always negative.
final class TonWalletTransactionTypeStakingDeposit
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeStakingDeposit** *(tonWalletTransactionTypeStakingDeposit)* - child of TonWalletTransactionType
  ///
  /// TON Grams were deposited for staking.
  ///
  /// * [amount]: The deposited amount, in the smallest units of TON Grams; always negative.
  const TonWalletTransactionTypeStakingDeposit({
    required this.amount,
  });

  /// The deposited amount, in the smallest units of TON Grams; always negative
  final int amount;

  /// Parse from a json
  factory TonWalletTransactionTypeStakingDeposit.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeStakingDeposit(
        amount:
            json['amount'] is int ? json['amount'] : int.parse(json['amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "amount": amount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [amount]: The deposited amount, in the smallest units of TON Grams; always negative
  @override
  TonWalletTransactionTypeStakingDeposit copyWith({
    int? amount,
  }) =>
      TonWalletTransactionTypeStakingDeposit(
        amount: amount ?? this.amount,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeStakingDeposit';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeStakingWithdrawal** *(tonWalletTransactionTypeStakingWithdrawal)* - child of TonWalletTransactionType
///
/// Staked TON Grams were withdrawn to the wallet.
///
/// * [amount]: The received amount including staking rewards, in the smallest units of TON Grams.
final class TonWalletTransactionTypeStakingWithdrawal
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeStakingWithdrawal** *(tonWalletTransactionTypeStakingWithdrawal)* - child of TonWalletTransactionType
  ///
  /// Staked TON Grams were withdrawn to the wallet.
  ///
  /// * [amount]: The received amount including staking rewards, in the smallest units of TON Grams.
  const TonWalletTransactionTypeStakingWithdrawal({
    required this.amount,
  });

  /// The received amount including staking rewards, in the smallest units of TON Grams
  final int amount;

  /// Parse from a json
  factory TonWalletTransactionTypeStakingWithdrawal.fromJson(
          Map<String, dynamic> json) =>
      TonWalletTransactionTypeStakingWithdrawal(
        amount:
            json['amount'] is int ? json['amount'] : int.parse(json['amount']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "amount": amount,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [amount]: The received amount including staking rewards, in the smallest units of TON Grams
  @override
  TonWalletTransactionTypeStakingWithdrawal copyWith({
    int? amount,
  }) =>
      TonWalletTransactionTypeStakingWithdrawal(
        amount: amount ?? this.amount,
      );

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeStakingWithdrawal';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeStakingWithdrawalRequest** *(tonWalletTransactionTypeStakingWithdrawalRequest)* - child of TonWalletTransactionType
///
/// A withdrawal of staked TON Grams was requested. The TON Grams will be received in a separate transaction after the end of the current staking round.
final class TonWalletTransactionTypeStakingWithdrawalRequest
    extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeStakingWithdrawalRequest** *(tonWalletTransactionTypeStakingWithdrawalRequest)* - child of TonWalletTransactionType
  ///
  /// A withdrawal of staked TON Grams was requested. The TON Grams will be received in a separate transaction after the end of the current staking round.
  const TonWalletTransactionTypeStakingWithdrawalRequest();

  /// Parse from a json
  factory TonWalletTransactionTypeStakingWithdrawalRequest.fromJson(
          Map<String, dynamic> json) =>
      const TonWalletTransactionTypeStakingWithdrawalRequest();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  TonWalletTransactionTypeStakingWithdrawalRequest copyWith() =>
      const TonWalletTransactionTypeStakingWithdrawalRequest();

  /// TDLib object type
  static const String defaultObjectId =
      'tonWalletTransactionTypeStakingWithdrawalRequest';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **TonWalletTransactionTypeKeyChange** *(tonWalletTransactionTypeKeyChange)* - child of TonWalletTransactionType
///
/// Change of the wallet key.
final class TonWalletTransactionTypeKeyChange extends TonWalletTransactionType {
  /// **TonWalletTransactionTypeKeyChange** *(tonWalletTransactionTypeKeyChange)* - child of TonWalletTransactionType
  ///
  /// Change of the wallet key.
  const TonWalletTransactionTypeKeyChange();

  /// Parse from a json
  factory TonWalletTransactionTypeKeyChange.fromJson(
          Map<String, dynamic> json) =>
      const TonWalletTransactionTypeKeyChange();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  TonWalletTransactionTypeKeyChange copyWith() =>
      const TonWalletTransactionTypeKeyChange();

  /// TDLib object type
  static const String defaultObjectId = 'tonWalletTransactionTypeKeyChange';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
