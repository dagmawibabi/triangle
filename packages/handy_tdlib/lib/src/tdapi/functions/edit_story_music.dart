part of '../tdapi.dart';

/// **EditStoryMusic** *(editStoryMusic)* - TDLib function
///
/// Changes the music attached to a story. Can be called only if story.can_be_edited == true and the story isn't being edited now.
///
/// * [storyPosterChatId]: Identifier of the chat that posted the story.
/// * [storyId]: Identifier of the story to edit.
/// * [music]: The new music; pass null to remove music from the story. The music can be up to 60 seconds long *(optional)*.
///
/// [Ok] is returned on completion.
final class EditStoryMusic extends TdFunction {
  /// **EditStoryMusic** *(editStoryMusic)* - TDLib function
  ///
  /// Changes the music attached to a story. Can be called only if story.can_be_edited == true and the story isn't being edited now.
  ///
  /// * [storyPosterChatId]: Identifier of the chat that posted the story.
  /// * [storyId]: Identifier of the story to edit.
  /// * [music]: The new music; pass null to remove music from the story. The music can be up to 60 seconds long *(optional)*.
  ///
  /// [Ok] is returned on completion.
  const EditStoryMusic({
    required this.storyPosterChatId,
    required this.storyId,
    this.music,
  });

  /// Identifier of the chat that posted the story
  final int storyPosterChatId;

  /// Identifier of the story to edit
  final int storyId;

  /// The new music; pass null to remove music from the story. The music can be up to 60 seconds long
  final InputAudio? music;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "story_poster_chat_id": storyPosterChatId,
      "story_id": storyId,
      "music": music?.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [story_poster_chat_id]: Identifier of the chat that posted the story
  /// * [story_id]: Identifier of the story to edit
  /// * [music]: The new music; pass null to remove music from the story. The music can be up to 60 seconds long
  EditStoryMusic copyWith({
    int? storyPosterChatId,
    int? storyId,
    InputAudio? music,
  }) =>
      EditStoryMusic(
        storyPosterChatId: storyPosterChatId ?? this.storyPosterChatId,
        storyId: storyId ?? this.storyId,
        music: music ?? this.music,
      );

  /// TDLib object type
  static const String defaultObjectId = 'editStoryMusic';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
