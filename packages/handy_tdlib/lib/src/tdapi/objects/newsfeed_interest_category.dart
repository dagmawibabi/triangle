part of '../tdapi.dart';

/// **NewsfeedInterestCategory** *(newsfeedInterestCategory)* - basic class
///
/// Describes an interest category used to recommend messages for the newsfeed.
///
/// * [id]: Unique identifier of the category.
/// * [title]: Title of the category.
/// * [emoji]: Emoji corresponding to the category; may be empty.
/// * [customEmojiId]: Identifier of the custom emoji corresponding to the category; 0 if none.
final class NewsfeedInterestCategory extends TdObject {
  /// **NewsfeedInterestCategory** *(newsfeedInterestCategory)* - basic class
  ///
  /// Describes an interest category used to recommend messages for the newsfeed.
  ///
  /// * [id]: Unique identifier of the category.
  /// * [title]: Title of the category.
  /// * [emoji]: Emoji corresponding to the category; may be empty.
  /// * [customEmojiId]: Identifier of the custom emoji corresponding to the category; 0 if none.
  const NewsfeedInterestCategory({
    required this.id,
    required this.title,
    required this.emoji,
    required this.customEmojiId,
  });

  /// Unique identifier of the category
  final int id;

  /// Title of the category
  final String title;

  /// Emoji corresponding to the category; may be empty
  final String emoji;

  /// Identifier of the custom emoji corresponding to the category; 0 if none
  final int customEmojiId;

  /// Parse from a json
  factory NewsfeedInterestCategory.fromJson(Map<String, dynamic> json) =>
      NewsfeedInterestCategory(
        id: json['id'],
        title: json['title'],
        emoji: json['emoji'],
        customEmojiId: json['custom_emoji_id'] is int
            ? json['custom_emoji_id']
            : int.tryParse(json['custom_emoji_id'] ?? "") ?? 0,
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "id": id,
      "title": title,
      "emoji": emoji,
      "custom_emoji_id": customEmojiId,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [id]: Unique identifier of the category
  /// * [title]: Title of the category
  /// * [emoji]: Emoji corresponding to the category; may be empty
  /// * [custom_emoji_id]: Identifier of the custom emoji corresponding to the category; 0 if none
  NewsfeedInterestCategory copyWith({
    int? id,
    String? title,
    String? emoji,
    int? customEmojiId,
  }) =>
      NewsfeedInterestCategory(
        id: id ?? this.id,
        title: title ?? this.title,
        emoji: emoji ?? this.emoji,
        customEmojiId: customEmojiId ?? this.customEmojiId,
      );

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedInterestCategory';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
