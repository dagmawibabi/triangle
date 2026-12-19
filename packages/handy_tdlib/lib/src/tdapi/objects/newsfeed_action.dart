part of '../tdapi.dart';

/// **NewsfeedAction** *(newsfeedAction)* - parent
///
/// Describes an action with a message or a chat from the newsfeed that can't be observed by the server.
sealed class NewsfeedAction extends TdObject {
  /// **NewsfeedAction** *(newsfeedAction)* - parent
  ///
  /// Describes an action with a message or a chat from the newsfeed that can't be observed by the server.
  const NewsfeedAction();

  /// a NewsfeedAction return type can be :
  /// * [NewsfeedActionShareMessage]
  /// * [NewsfeedActionCopyMessageLink]
  /// * [NewsfeedActionOpenLink]
  /// * [NewsfeedActionOpenMedia]
  /// * [NewsfeedActionHideChat]
  /// * [NewsfeedActionOpenChat]
  /// * [NewsfeedActionOpenMessage]
  /// * [NewsfeedActionOpenInstantView]
  factory NewsfeedAction.fromJson(Map<String, dynamic> json) {
    switch (json["@type"]) {
      case NewsfeedActionShareMessage.defaultObjectId:
        return NewsfeedActionShareMessage.fromJson(json);
      case NewsfeedActionCopyMessageLink.defaultObjectId:
        return NewsfeedActionCopyMessageLink.fromJson(json);
      case NewsfeedActionOpenLink.defaultObjectId:
        return NewsfeedActionOpenLink.fromJson(json);
      case NewsfeedActionOpenMedia.defaultObjectId:
        return NewsfeedActionOpenMedia.fromJson(json);
      case NewsfeedActionHideChat.defaultObjectId:
        return NewsfeedActionHideChat.fromJson(json);
      case NewsfeedActionOpenChat.defaultObjectId:
        return NewsfeedActionOpenChat.fromJson(json);
      case NewsfeedActionOpenMessage.defaultObjectId:
        return NewsfeedActionOpenMessage.fromJson(json);
      case NewsfeedActionOpenInstantView.defaultObjectId:
        return NewsfeedActionOpenInstantView.fromJson(json);
      default:
        throw FormatException(
          "Unknown object ${json["@type"]} (expected child of NewsfeedAction)",
          json,
        );
    }
  }

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson();

  /// Copy instance with no modifications.
  NewsfeedAction copyWith();

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedAction';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedActionShareMessage** *(newsfeedActionShareMessage)* - child of NewsfeedAction
///
/// The message was shared outside of the app.
final class NewsfeedActionShareMessage extends NewsfeedAction {
  /// **NewsfeedActionShareMessage** *(newsfeedActionShareMessage)* - child of NewsfeedAction
  ///
  /// The message was shared outside of the app.
  const NewsfeedActionShareMessage();

  /// Parse from a json
  factory NewsfeedActionShareMessage.fromJson(Map<String, dynamic> json) =>
      const NewsfeedActionShareMessage();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  NewsfeedActionShareMessage copyWith() => const NewsfeedActionShareMessage();

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedActionShareMessage';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedActionCopyMessageLink** *(newsfeedActionCopyMessageLink)* - child of NewsfeedAction
///
/// A link to the message was copied.
final class NewsfeedActionCopyMessageLink extends NewsfeedAction {
  /// **NewsfeedActionCopyMessageLink** *(newsfeedActionCopyMessageLink)* - child of NewsfeedAction
  ///
  /// A link to the message was copied.
  const NewsfeedActionCopyMessageLink();

  /// Parse from a json
  factory NewsfeedActionCopyMessageLink.fromJson(Map<String, dynamic> json) =>
      const NewsfeedActionCopyMessageLink();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  NewsfeedActionCopyMessageLink copyWith() =>
      const NewsfeedActionCopyMessageLink();

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedActionCopyMessageLink';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedActionOpenLink** *(newsfeedActionOpenLink)* - child of NewsfeedAction
///
/// A link from the message was opened.
///
/// * [isInApp]: Pass true if the link was opened in the in-app browser; pass false if the link was opened in an external browser.
final class NewsfeedActionOpenLink extends NewsfeedAction {
  /// **NewsfeedActionOpenLink** *(newsfeedActionOpenLink)* - child of NewsfeedAction
  ///
  /// A link from the message was opened.
  ///
  /// * [isInApp]: Pass true if the link was opened in the in-app browser; pass false if the link was opened in an external browser.
  const NewsfeedActionOpenLink({
    required this.isInApp,
  });

  /// Pass true if the link was opened in the in-app browser; pass false if the link was opened in an external browser
  final bool isInApp;

  /// Parse from a json
  factory NewsfeedActionOpenLink.fromJson(Map<String, dynamic> json) =>
      NewsfeedActionOpenLink(
        isInApp: json['is_in_app'],
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "is_in_app": isInApp,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [is_in_app]: Pass true if the link was opened in the in-app browser; pass false if the link was opened in an external browser
  @override
  NewsfeedActionOpenLink copyWith({
    bool? isInApp,
  }) =>
      NewsfeedActionOpenLink(
        isInApp: isInApp ?? this.isInApp,
      );

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedActionOpenLink';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedActionOpenMedia** *(newsfeedActionOpenMedia)* - child of NewsfeedAction
///
/// A media file from the message was opened.
///
/// * [fileType]: Type of the opened file; must be one of fileTypeAnimation, fileTypeAudio, fileTypeDocument, fileTypePhoto, fileTypeVideo, fileTypeVideoNote, or fileTypeVoiceNote.
final class NewsfeedActionOpenMedia extends NewsfeedAction {
  /// **NewsfeedActionOpenMedia** *(newsfeedActionOpenMedia)* - child of NewsfeedAction
  ///
  /// A media file from the message was opened.
  ///
  /// * [fileType]: Type of the opened file; must be one of fileTypeAnimation, fileTypeAudio, fileTypeDocument, fileTypePhoto, fileTypeVideo, fileTypeVideoNote, or fileTypeVoiceNote.
  const NewsfeedActionOpenMedia({
    required this.fileType,
  });

  /// Type of the opened file; must be one of fileTypeAnimation, fileTypeAudio, fileTypeDocument, fileTypePhoto, fileTypeVideo, fileTypeVideoNote, or fileTypeVoiceNote
  final FileType fileType;

  /// Parse from a json
  factory NewsfeedActionOpenMedia.fromJson(Map<String, dynamic> json) =>
      NewsfeedActionOpenMedia(
        fileType: FileType.fromJson(json['file_type']),
      );

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
      "file_type": fileType.toJson(),
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [file_type]: Type of the opened file; must be one of fileTypeAnimation, fileTypeAudio, fileTypeDocument, fileTypePhoto, fileTypeVideo, fileTypeVideoNote, or fileTypeVoiceNote
  @override
  NewsfeedActionOpenMedia copyWith({
    FileType? fileType,
  }) =>
      NewsfeedActionOpenMedia(
        fileType: fileType ?? this.fileType,
      );

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedActionOpenMedia';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedActionHideChat** *(newsfeedActionHideChat)* - child of NewsfeedAction
///
/// The chat was hidden in the newsfeed.
final class NewsfeedActionHideChat extends NewsfeedAction {
  /// **NewsfeedActionHideChat** *(newsfeedActionHideChat)* - child of NewsfeedAction
  ///
  /// The chat was hidden in the newsfeed.
  const NewsfeedActionHideChat();

  /// Parse from a json
  factory NewsfeedActionHideChat.fromJson(Map<String, dynamic> json) =>
      const NewsfeedActionHideChat();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  NewsfeedActionHideChat copyWith() => const NewsfeedActionHideChat();

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedActionHideChat';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedActionOpenChat** *(newsfeedActionOpenChat)* - child of NewsfeedAction
///
/// The chat was opened from the newsfeed.
final class NewsfeedActionOpenChat extends NewsfeedAction {
  /// **NewsfeedActionOpenChat** *(newsfeedActionOpenChat)* - child of NewsfeedAction
  ///
  /// The chat was opened from the newsfeed.
  const NewsfeedActionOpenChat();

  /// Parse from a json
  factory NewsfeedActionOpenChat.fromJson(Map<String, dynamic> json) =>
      const NewsfeedActionOpenChat();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  NewsfeedActionOpenChat copyWith() => const NewsfeedActionOpenChat();

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedActionOpenChat';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedActionOpenMessage** *(newsfeedActionOpenMessage)* - child of NewsfeedAction
///
/// The message was opened in the chat.
final class NewsfeedActionOpenMessage extends NewsfeedAction {
  /// **NewsfeedActionOpenMessage** *(newsfeedActionOpenMessage)* - child of NewsfeedAction
  ///
  /// The message was opened in the chat.
  const NewsfeedActionOpenMessage();

  /// Parse from a json
  factory NewsfeedActionOpenMessage.fromJson(Map<String, dynamic> json) =>
      const NewsfeedActionOpenMessage();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  NewsfeedActionOpenMessage copyWith() => const NewsfeedActionOpenMessage();

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedActionOpenMessage';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}

/// **NewsfeedActionOpenInstantView** *(newsfeedActionOpenInstantView)* - child of NewsfeedAction
///
/// An Instant View of a link from the message was opened.
final class NewsfeedActionOpenInstantView extends NewsfeedAction {
  /// **NewsfeedActionOpenInstantView** *(newsfeedActionOpenInstantView)* - child of NewsfeedAction
  ///
  /// An Instant View of a link from the message was opened.
  const NewsfeedActionOpenInstantView();

  /// Parse from a json
  factory NewsfeedActionOpenInstantView.fromJson(Map<String, dynamic> json) =>
      const NewsfeedActionOpenInstantView();

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson() {
    return {
      "@type": defaultObjectId,
    };
  }

  /// Copy instance with no modifications.
  @override
  NewsfeedActionOpenInstantView copyWith() =>
      const NewsfeedActionOpenInstantView();

  /// TDLib object type
  static const String defaultObjectId = 'newsfeedActionOpenInstantView';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
