part of '../tdapi.dart';

/// **GetGiftMintingUrl** *(getGiftMintingUrl)* - TDLib function
///
/// Returns a URL for minting an upgraded gift as an NFT on the TON blockchain; requires owner privileges for gifts owned by a chat.. The user must have a valid temporary password; see createTemporaryPassword.
///
/// * [receivedGiftId]: Identifier of the gift.
///
/// [HttpUrl] is returned on completion.
final class GetGiftMintingUrl extends TdFunction {
  /// **GetGiftMintingUrl** *(getGiftMintingUrl)* - TDLib function
  ///
  /// Returns a URL for minting an upgraded gift as an NFT on the TON blockchain; requires owner privileges for gifts owned by a chat.. The user must have a valid temporary password; see createTemporaryPassword.
  ///
  /// * [receivedGiftId]: Identifier of the gift.
  ///
  /// [HttpUrl] is returned on completion.
  const GetGiftMintingUrl({
    required this.receivedGiftId,
  });

  /// Identifier of the gift
  final String receivedGiftId;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "received_gift_id": receivedGiftId,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [received_gift_id]: Identifier of the gift
  GetGiftMintingUrl copyWith({
    String? receivedGiftId,
  }) =>
      GetGiftMintingUrl(
        receivedGiftId: receivedGiftId ?? this.receivedGiftId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'getGiftMintingUrl';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
