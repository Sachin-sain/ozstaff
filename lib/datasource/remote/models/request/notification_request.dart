import 'dart:convert';

String notificationRequestToJson(NotificationRequest data) => json.encode(data.toJson());

class NotificationRequest {
  final int page;
  final String status;

  NotificationRequest({
    required this.page,
    required this.status,
  });


  Map<String, dynamic> toJson() => {
    "page": page,
    "status": status,
  };
}
