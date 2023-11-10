import 'dart:convert';

FileUploadResponse fileUploadResponseFromJson(String str) =>
    FileUploadResponse.fromJson(json.decode(str));

class FileUploadResponse {
  final String? message;
  final String? code;
  final FileData? data;

  FileUploadResponse({
    this.message,
    this.code,
    this.data,
  });

  factory FileUploadResponse.fromJson(Map<String, dynamic> json) =>
      FileUploadResponse(
        message: json["message"],
        code: json["code"],
        data: json["data"] == null ? null : FileData.fromJson(json["data"]),
      );
}

class FileData {
  final String? fileName;
  final String? fileUrl;

  FileData({
    this.fileName,
    this.fileUrl,
  });

  factory FileData.fromJson(Map<String, dynamic> json) => FileData(
        fileName: json["filename"],
        fileUrl: json["file_url"],
      );
}
