import 'dart:convert';

String attachmentRequestToJson(AttachmentRequest data) =>
    json.encode(data.toJson());

class AttachmentRequest {
  final String name;
  final String url;
  final int? size;

  AttachmentRequest({
    required this.name,
    required this.url,
    this.size,
  });

  Map<String, dynamic> toJson() => {
        name: url,
      };
}
