part of '../tdapi.dart';

/// **NewsfeedItem** *(newsfeedItem)* - parent
///
/// Describes an item in the list of recommended messages from the newsfeed.
sealed class NewsfeedItem extends TdObject {
  /// **NewsfeedItem** *(newsfeedItem)* - parent
  ///
  /// Describes an item in the list of recommended messages from the newsfeed.
  const NewsfeedItem();

  /// a NewsfeedItem return type can be :
  /// * [NewsfeedItemMessage]
  /// * [NewsfeedItemMessageAlbum]
  /// * [NewsfeedItemInterestCategories]
  factory NewsfeedItem.fromJson(Map<String, dynamic> json) {
    switch (json["@type"]) {
      case NewsfeedItemMessage.defaultObjectId:
        return NewsfeedItemMessage.fromJson(json);
      case NewsfeedItemMessageAlbum.defaultObjectId:
        return NewsfeedItemMessageAlbum.fromJson(json);
      case NewsfeedItemInterestCategories.defaultObjectId:
        return NewsfeedItemInterestCategories.fromJson(json);
      default:
        throw FormatException(
          "Unknown object ${json["@type"]} (expected child of NewsfeedItem)",
          json,
        );
    }
  }

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson();

  /// Copy instance with no modifications.
  NewsfeedItem copyWith();

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedItem';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedItemMessage** *(newsfeedItemMessage)* - child of NewsfeedItem
///
/// A message.
///
/// * [message]: The message.
/// * [recommendationRank]: 1-based rank of the message in the list of recommended messages.
final class NewsfeedItemMessage extends NewsfeedItem {
  /// **NewsfeedItemMessage** *(newsfeedItemMessage)* - child of NewsfeedItem
  ///
  /// A message.
  ///
  /// * [message]: The message.
  /// * [recommendationRank]: 1-based rank of the message in the list of recommended messages.
  const NewsfeedItemMessage({
    required this.message,
    required this.recommendationRank,
  });

  /// The message
  final Message message;

  /// 1-based rank of the message in the list of recommended messages
  final int recommendationRank;

  /// Parse from a json
  factory NewsfeedItemMessage.fromJson(Map<String, dynamic> json) =>
      NewsfeedItemMessage(
        message: Message.fromJson(json['message']),
        recommendationRank: json['recommendation_rank'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "message": message.toJson(),
      "recommendation_rank": recommendationRank,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [message]: The message
  /// * [recommendation_rank]: 1-based rank of the message in the list of recommended messages
  @override
  NewsfeedItemMessage copyWith({
    Message? message,
    int? recommendationRank,
  }) =>
      NewsfeedItemMessage(
        message: message ?? this.message,
        recommendationRank: recommendationRank ?? this.recommendationRank,
      );

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedItemMessage';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedItemMessageAlbum** *(newsfeedItemMessageAlbum)* - child of NewsfeedItem
///
/// An album of messages.
///
/// * [messages]: The messages in the album in the order of increasing message identifiers.
/// * [firstRecommendationRank]: 1-based rank of the first message of the album in the list of recommended messages; the other messages of the album have consecutive ranks.
final class NewsfeedItemMessageAlbum extends NewsfeedItem {
  /// **NewsfeedItemMessageAlbum** *(newsfeedItemMessageAlbum)* - child of NewsfeedItem
  ///
  /// An album of messages.
  ///
  /// * [messages]: The messages in the album in the order of increasing message identifiers.
  /// * [firstRecommendationRank]: 1-based rank of the first message of the album in the list of recommended messages; the other messages of the album have consecutive ranks.
  const NewsfeedItemMessageAlbum({
    required this.messages,
    required this.firstRecommendationRank,
  });

  /// The messages in the album in the order of increasing message identifiers
  final List<Message> messages;

  /// 1-based rank of the first message of the album in the list of recommended messages; the other messages of the album have consecutive ranks
  final int firstRecommendationRank;

  /// Parse from a json
  factory NewsfeedItemMessageAlbum.fromJson(Map<String, dynamic> json) =>
      NewsfeedItemMessageAlbum(
        messages: List<Message>.from((json['messages'] ?? [])
            .map((item) => Message.fromJson(item))
            .toList()),
        firstRecommendationRank: json['first_recommendation_rank'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "messages": messages.map((i) => i.toJson()).toList(),
      "first_recommendation_rank": firstRecommendationRank,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [messages]: The messages in the album in the order of increasing message identifiers
  /// * [first_recommendation_rank]: 1-based rank of the first message of the album in the list of recommended messages; the other messages of the album have consecutive ranks
  @override
  NewsfeedItemMessageAlbum copyWith({
    List<Message>? messages,
    int? firstRecommendationRank,
  }) =>
      NewsfeedItemMessageAlbum(
        messages: messages ?? this.messages,
        firstRecommendationRank:
            firstRecommendationRank ?? this.firstRecommendationRank,
      );

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedItemMessageAlbum';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedItemInterestCategories** *(newsfeedItemInterestCategories)* - child of NewsfeedItem
///
/// A block for choosing interest categories of the user. Use getNewsfeedInterestCategories to get the list of available interest categories.
final class NewsfeedItemInterestCategories extends NewsfeedItem {
  /// **NewsfeedItemInterestCategories** *(newsfeedItemInterestCategories)* - child of NewsfeedItem
  ///
  /// A block for choosing interest categories of the user. Use getNewsfeedInterestCategories to get the list of available interest categories.
  const NewsfeedItemInterestCategories();

  /// Parse from a json
  factory NewsfeedItemInterestCategories.fromJson(Map<String, dynamic> json) =>
      const NewsfeedItemInterestCategories();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  NewsfeedItemInterestCategories copyWith() =>
      const NewsfeedItemInterestCategories();

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedItemInterestCategories';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
