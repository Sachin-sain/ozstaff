import 'dart:convert';

String changeShiftRequestToJson(ChangeShiftRequest data) =>
    json.encode(data.toJson());

class ChangeShiftRequest {
  final String status;
  final String shiftId;
  final String reason;

  ChangeShiftRequest({
    required this.status,
    required this.shiftId,
    required this.reason,
  });

  Map<String, dynamic> toJson() => {
        "status": status,
        "shift_id": shiftId,
        "status_reason": reason,
      };
}
