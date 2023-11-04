import 'dart:convert';

String ticketRequestToJson(TicketsRequest data) => json.encode(data.toJson());

class TicketsRequest {
  final String page;
  final String perPage;
  final String keyword;

  TicketsRequest({
    required this.page,
    required this.perPage,
    required this.keyword,
  });

  Map<String, dynamic> toJson() => {
        "page": page,
        "per_page": perPage,
        "keyword": keyword,
      };
}
