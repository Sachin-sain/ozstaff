import 'dart:convert';

import 'package:ozstaff/datasource/remote/models/request/attachment_request.dart';

String createTicketRequestToJson(CreateTicketsRequest data) =>
    json.encode(data.toJson());

class CreateTicketsRequest {
  final String subject;
  final String description;
  final String company;
  final List<AttachmentRequest>? attachment;

  CreateTicketsRequest({
    required this.subject,
    required this.description,
    required this.company,
    this.attachment,
  });

  Map<String, dynamic> toJson() => {
        "subject": subject,
        "description": description,
        "company": company,
        "attachment": getAttachmentToJson(),
      };

  List<Map>? getAttachmentToJson() {
    final attahcments = attachment ?? [];
    int index = 0;
    return attahcments.isEmpty
        ? null
        : attachment!.map((e) {
            return {'${index++}': e.name};
          }).toList();
  }
}
