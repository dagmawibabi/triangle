part of '../tdapi.dart';

/// **ReadNewsfeed** *(readNewsfeed)* - TDLib function
///
/// Marks messages in the newsfeed as read up to the specified position.
///
/// * [chatFolderId]: Identifier of the chat folder whose newsfeed is read; pass 0 to read the newsfeed of all joined channels.
/// * [position]: Position of the last read message in the newsfeed.
///
/// [Ok] is returned on completion.
final class ReadNewsfeed extends TdFunction {
  /// **ReadNewsfeed** *(readNewsfeed)* - TDLib function
  ///
  /// Marks messages in the newsfeed as read up to the specified position.
  ///
  /// * [chatFolderId]: Identifier of the chat folder whose newsfeed is read; pass 0 to read the newsfeed of all joined channels.
  /// * [position]: Position of the last read message in the newsfeed.
  ///
  /// [Ok] is returned on completion.
  const ReadNewsfeed({
    required this.chatFolderId,
    required this.position,
  });

  /// Identifier of the chat folder whose newsfeed is read; pass 0 to read the newsfeed of all joined channels
  final int chatFolderId;

  /// Position of the last read message in the newsfeed
  final NewsfeedPosition position;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "chat_folder_id": chatFolderId,
      "position": position.toJson(),
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [chat_folder_id]: Identifier of the chat folder whose newsfeed is read; pass 0 to read the newsfeed of all joined channels
  /// * [position]: Position of the last read message in the newsfeed
  ReadNewsfeed copyWith({
    int? chatFolderId,
    NewsfeedPosition? position,
  }) =>
      ReadNewsfeed(
        chatFolderId: chatFolderId ?? this.chatFolderId,
        position: position ?? this.position,
      );

  /// TDLib object type
  static const String defaultObjectId = 'readNewsfeed';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
