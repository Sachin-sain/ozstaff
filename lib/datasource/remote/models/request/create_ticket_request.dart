import 'dart:convert';

String createTicketRequestToJson(CreateTicketsRequest data) =>
    json.encode(data.toJson());

class CreateTicketsRequest {
  final String subject;
  final String description;
  final String company;
  final List<String> attachment;

  CreateTicketsRequest({
    required this.subject,
    required this.description,
    required this.company,
    required this.attachment,
  });

  Map<String, dynamic> toJson() => {
        "subject": subject,
        "description": description,
        "company": company,
        "attachment": attachment,
      };
}
