part of '../tdapi.dart';

/// **WidgetQueryType** *(widgetQueryType)* - parent
///
/// Describes type of widget query.
sealed class WidgetQueryType extends TdObject {
  /// **WidgetQueryType** *(widgetQueryType)* - parent
  ///
  /// Describes type of widget query.
  const WidgetQueryType();

  /// a WidgetQueryType return type can be :
  /// * [WidgetQueryTypeData]
  /// * [WidgetQueryTypeSignData]
  /// * [WidgetQueryTypeSentTransaction]
  factory WidgetQueryType.fromJson(Map<String, dynamic> json) {
    switch (json["@type"]) {
      case WidgetQueryTypeData.defaultObjectId:
        return WidgetQueryTypeData.fromJson(json);
      case WidgetQueryTypeSignData.defaultObjectId:
        return WidgetQueryTypeSignData.fromJson(json);
      case WidgetQueryTypeSentTransaction.defaultObjectId:
        return WidgetQueryTypeSentTransaction.fromJson(json);
      default:
        throw FormatException(
          "Unknown object ${json["@type"]} (expected child of WidgetQueryType)",
          json,
        );
    }
  }

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson();

  /// Copy instance with no modifications.
  WidgetQueryType copyWith();

  /// TDLib object type
  static const String defaultObjectId = 'widgetQueryType';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **WidgetQueryTypeData** *(widgetQueryTypeData)* - child of WidgetQueryType
///
/// The query contains data for the bot.
///
/// * [withWallet]: True, if the TON wallet card of the user who sends the query is sent to the bot along with the query.
final class WidgetQueryTypeData extends WidgetQueryType {
  /// **WidgetQueryTypeData** *(widgetQueryTypeData)* - child of WidgetQueryType
  ///
  /// The query contains data for the bot.
  ///
  /// * [withWallet]: True, if the TON wallet card of the user who sends the query is sent to the bot along with the query.
  const WidgetQueryTypeData({
    required this.withWallet,
  });

  /// True, if the TON wallet card of the user who sends the query is sent to the bot along with the query
  final bool withWallet;

  /// Parse from a json
  factory WidgetQueryTypeData.fromJson(Map<String, dynamic> json) =>
      WidgetQueryTypeData(
        withWallet: json['with_wallet'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "with_wallet": withWallet,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [with_wallet]: True, if the TON wallet card of the user who sends the query is sent to the bot along with the query
  @override
  WidgetQueryTypeData copyWith({
    bool? withWallet,
  }) =>
      WidgetQueryTypeData(
        withWallet: withWallet ?? this.withWallet,
      );

  /// TDLib object type
  static const String defaultObjectId = 'widgetQueryTypeData';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **WidgetQueryTypeSignData** *(widgetQueryTypeSignData)* - child of WidgetQueryType
///
/// The query contains data signed by a TON wallet of the user who sends the query.
///
/// * [wallet]: The wallet that signed the data.
/// * [signData]: JSON-serialized signed data.
final class WidgetQueryTypeSignData extends WidgetQueryType {
  /// **WidgetQueryTypeSignData** *(widgetQueryTypeSignData)* - child of WidgetQueryType
  ///
  /// The query contains data signed by a TON wallet of the user who sends the query.
  ///
  /// * [wallet]: The wallet that signed the data.
  /// * [signData]: JSON-serialized signed data.
  const WidgetQueryTypeSignData({
    required this.wallet,
    required this.signData,
  });

  /// The wallet that signed the data
  final WidgetQueryWallet wallet;

  /// JSON-serialized signed data
  final String signData;

  /// Parse from a json
  factory WidgetQueryTypeSignData.fromJson(Map<String, dynamic> json) =>
      WidgetQueryTypeSignData(
        wallet: WidgetQueryWallet.fromJson(json['wallet']),
        signData: json['sign_data'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "wallet": wallet.toJson(),
      "sign_data": signData,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [wallet]: The wallet that signed the data
  /// * [sign_data]: JSON-serialized signed data
  @override
  WidgetQueryTypeSignData copyWith({
    WidgetQueryWallet? wallet,
    String? signData,
  }) =>
      WidgetQueryTypeSignData(
        wallet: wallet ?? this.wallet,
        signData: signData ?? this.signData,
      );

  /// TDLib object type
  static const String defaultObjectId = 'widgetQueryTypeSignData';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **WidgetQueryTypeSentTransaction** *(widgetQueryTypeSentTransaction)* - child of WidgetQueryType
///
/// The query notifies the bot about a transaction sent from a TON wallet of the user who sends the query.
///
/// * [wallet]: The wallet from which the transaction was sent.
/// * [msgHash]: Value of msg_hash of the transaction.
final class WidgetQueryTypeSentTransaction extends WidgetQueryType {
  /// **WidgetQueryTypeSentTransaction** *(widgetQueryTypeSentTransaction)* - child of WidgetQueryType
  ///
  /// The query notifies the bot about a transaction sent from a TON wallet of the user who sends the query.
  ///
  /// * [wallet]: The wallet from which the transaction was sent.
  /// * [msgHash]: Value of msg_hash of the transaction.
  const WidgetQueryTypeSentTransaction({
    required this.wallet,
    required this.msgHash,
  });

  /// The wallet from which the transaction was sent
  final WidgetQueryWallet wallet;

  /// Value of msg_hash of the transaction
  final String msgHash;

  /// Parse from a json
  factory WidgetQueryTypeSentTransaction.fromJson(Map<String, dynamic> json) =>
      WidgetQueryTypeSentTransaction(
        wallet: WidgetQueryWallet.fromJson(json['wallet']),
        msgHash: json['msg_hash'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "wallet": wallet.toJson(),
      "msg_hash": msgHash,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [wallet]: The wallet from which the transaction was sent
  /// * [msg_hash]: Value of msg_hash of the transaction
  @override
  WidgetQueryTypeSentTransaction copyWith({
    WidgetQueryWallet? wallet,
    String? msgHash,
  }) =>
      WidgetQueryTypeSentTransaction(
        wallet: wallet ?? this.wallet,
        msgHash: msgHash ?? this.msgHash,
      );

  /// TDLib object type
  static const String defaultObjectId = 'widgetQueryTypeSentTransaction';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
