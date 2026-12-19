part of '../tdapi.dart';

/// **MintGift** *(mintGift)* - TDLib function
///
/// Mints an upgraded gift as an NFT on the TON blockchain and sends the NFT directly to the TON wallet of the current user, which is created automatically. if the user has no wallet yet; requires owner privileges for gifts owned by a chat. The user must have a valid temporary password; see createTemporaryPassword.. Minting is irreversible. The NFT will be received by the wallet in a few seconds after the request succeeds.
///
/// * [receivedGiftId]: Identifier of the gift.
/// * [keepOnProfile]: Pass true to keep the gift displayed on the user's or the chat's profile page after minting.
///
/// [Ok] is returned on completion.
final class MintGift extends TdFunction {
  /// **MintGift** *(mintGift)* - TDLib function
  ///
  /// Mints an upgraded gift as an NFT on the TON blockchain and sends the NFT directly to the TON wallet of the current user, which is created automatically. if the user has no wallet yet; requires owner privileges for gifts owned by a chat. The user must have a valid temporary password; see createTemporaryPassword.. Minting is irreversible. The NFT will be received by the wallet in a few seconds after the request succeeds.
  ///
  /// * [receivedGiftId]: Identifier of the gift.
  /// * [keepOnProfile]: Pass true to keep the gift displayed on the user's or the chat's profile page after minting.
  ///
  /// [Ok] is returned on completion.
  const MintGift({
    required this.receivedGiftId,
    required this.keepOnProfile,
  });

  /// Identifier of the gift
  final String receivedGiftId;

  /// Pass true to keep the gift displayed on the user's or the chat's profile page after minting
  final bool keepOnProfile;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "received_gift_id": receivedGiftId,
      "keep_on_profile": keepOnProfile,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [received_gift_id]: Identifier of the gift
  /// * [keep_on_profile]: Pass true to keep the gift displayed on the user's or the chat's profile page after minting
  MintGift copyWith({
    String? receivedGiftId,
    bool? keepOnProfile,
  }) =>
      MintGift(
        receivedGiftId: receivedGiftId ?? this.receivedGiftId,
        keepOnProfile: keepOnProfile ?? this.keepOnProfile,
      );

  /// TDLib object type
  static const String defaultObjectId = 'mintGift';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
