part of '../tdapi.dart';

/// **DownloadFile** *(downloadFile)* - TDLib function
///
/// Downloads a file from the cloud. Download progress and completion of the download will be notified through updateFile updates.
///
/// * [fileId]: Identifier of the file to download.
/// * [priority]: Priority of the download (1-32). The higher the priority, the earlier the file will be downloaded.. If the priorities of two files are equal, then the last one for which downloadFile/addFileToDownloads was called will be downloaded first.
/// * [offset]: The starting position from which the file needs to be downloaded.
/// * [limit]: Number of bytes that need to be downloaded starting from the "offset" position before the download will automatically be canceled; use 0 to download without a limit.
/// * [synchronous]: Pass true to return the response only after the file download has succeeded, has failed, has been canceled, or a new downloadFile request. with different offset/limit parameters was sent; pass false to return the file state immediately, just after the download has been started.
///
/// [File] is returned on completion.
final class DownloadFile extends TdFunction {
  /// **DownloadFile** *(downloadFile)* - TDLib function
  ///
  /// Downloads a file from the cloud. Download progress and completion of the download will be notified through updateFile updates.
  ///
  /// * [fileId]: Identifier of the file to download.
  /// * [priority]: Priority of the download (1-32). The higher the priority, the earlier the file will be downloaded.. If the priorities of two files are equal, then the last one for which downloadFile/addFileToDownloads was called will be downloaded first.
  /// * [offset]: The starting position from which the file needs to be downloaded.
  /// * [limit]: Number of bytes that need to be downloaded starting from the "offset" position before the download will automatically be canceled; use 0 to download without a limit.
  /// * [synchronous]: Pass true to return the response only after the file download has succeeded, has failed, has been canceled, or a new downloadFile request. with different offset/limit parameters was sent; pass false to return the file state immediately, just after the download has been started.
  ///
  /// [File] is returned on completion.
  const DownloadFile({
    required this.fileId,
    required this.priority,
    required this.offset,
    required this.limit,
    required this.synchronous,
  });

  /// Identifier of the file to download
  final int fileId;

  /// Priority of the download (1-32). The higher the priority, the earlier the file will be downloaded.. If the priorities of two files are equal, then the last one for which downloadFile/addFileToDownloads was called will be downloaded first
  final int priority;

  /// The starting position from which the file needs to be downloaded
  final int offset;

  /// Number of bytes that need to be downloaded starting from the "offset" position before the download will automatically be canceled; use 0 to download without a limit
  final int limit;

  /// Pass true to return the response only after the file download has succeeded, has failed, has been canceled, or a new downloadFile request. with different offset/limit parameters was sent; pass false to return the file state immediately, just after the download has been started
  final bool synchronous;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "file_id": fileId,
      "priority": priority,
      "offset": offset,
      "limit": limit,
      "synchronous": synchronous,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [file_id]: Identifier of the file to download
  /// * [priority]: Priority of the download (1-32). The higher the priority, the earlier the file will be downloaded.. If the priorities of two files are equal, then the last one for which downloadFile/addFileToDownloads was called will be downloaded first
  /// * [offset]: The starting position from which the file needs to be downloaded
  /// * [limit]: Number of bytes that need to be downloaded starting from the "offset" position before the download will automatically be canceled; use 0 to download without a limit
  /// * [synchronous]: Pass true to return the response only after the file download has succeeded, has failed, has been canceled, or a new downloadFile request. with different offset/limit parameters was sent; pass false to return the file state immediately, just after the download has been started
  DownloadFile copyWith({
    int? fileId,
    int? priority,
    int? offset,
    int? limit,
    bool? synchronous,
  }) =>
      DownloadFile(
        fileId: fileId ?? this.fileId,
        priority: priority ?? this.priority,
        offset: offset ?? this.offset,
        limit: limit ?? this.limit,
        synchronous: synchronous ?? this.synchronous,
      );

  /// TDLib object type
  static const String defaultObjectId = 'downloadFile';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
