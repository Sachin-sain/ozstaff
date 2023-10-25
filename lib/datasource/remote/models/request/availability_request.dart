import 'dart:convert';

String availabilityToJson(AvailabilityRequest data) => json.encode(data.toJson());

class AvailabilityRequest {
  final String status;
  final String reason;

  AvailabilityRequest({
   required this.status,
   required this.reason,
  });


  Map<String, dynamic> toJson() => {
    "status": status,
    "reason": reason,
  };
}
