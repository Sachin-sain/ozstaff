import 'dart:convert';

TicketsResponse ticketResponseFromJson(String str) =>
    TicketsResponse.fromJson(json.decode(str));

class TicketsResponse {
  final String? message;
  final List<Ticket> data;

  TicketsResponse({
    this.message,
    required this.data,
  });

  factory TicketsResponse.fromJson(Map<String, dynamic> json) =>
      TicketsResponse(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Ticket>.from(json["data"]!.map((x) => Ticket.fromJson(x))),
      );
}

class Ticket {
  final int? id;
  final String? subject;
  final int? ticketId;
  final int? ticketStatus;
  final DateTime? updatedAt;
  final String? status;
  final String? descriptionText;
  final String? waitingStatus;
  final String? description;
  final DateTime? createdAt;
  final List<TicketAttachment>? ticketAttachments;

  Ticket({
    this.id,
    this.subject,
    this.ticketId,
    this.ticketStatus,
    this.ticketAttachments,
    this.updatedAt,
    this.status,
    this.descriptionText,
    this.waitingStatus,
    this.description,
    this.createdAt,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) => Ticket(
        id: json["id"],
        subject: json["subject"],
        ticketId: json["ticket_id"],
        ticketStatus: json["ticket_status"],
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        status: json["status"],
        descriptionText: json["description_text"],
        waitingStatus: json["waiting_status"],
        description: json["description"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        ticketAttachments: json["ticket_attachments"] == null
            ? []
            : List<TicketAttachment>.from(json["ticket_attachments"]!
                .map((x) => TicketAttachment.fromJson(x))),
      );
}

class TicketAttachment {
  final int? id;
  final String? name;
  final int? ticketId;
  final int? ticketStatus;
  final DateTime? updatedAt;
  final String? url;
  final String? descriptionText;
  final String? waitingStatus;
  final String? description;
  final String? createdDate;
  final List<Ticket>? ticketAttachments;

  TicketAttachment({
    this.id,
    this.name,
    this.ticketId,
    this.ticketStatus,
    this.ticketAttachments,
    this.updatedAt,
    this.url,
    this.descriptionText,
    this.waitingStatus,
    this.description,
    this.createdDate,
  });

  factory TicketAttachment.fromJson(Map<String, dynamic> json) =>
      TicketAttachment(
        id: json["id"],
        name: json["name"],
        ticketId: json["ticket_id"],
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        url: json["url"],
        createdDate: json["created_date"],
      );
}
