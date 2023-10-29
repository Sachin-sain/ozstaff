import 'dart:convert';

String availabilityToJson(AvailabilityRequest data) =>
    json.encode(data.toJson());

class AvailabilityRequest {
  final String status;
  final String availabilityReason;

  AvailabilityRequest({
    required this.status,
    required this.availabilityReason,
  });

  Map<String, dynamic> toJson() => {
        "status": status,
        "availability_reason": availabilityReason,
      };
}
