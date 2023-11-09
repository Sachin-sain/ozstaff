import 'dart:convert';

String changeShiftRequestToJson(ChangeShiftRequest data) =>
    json.encode(data.toJson());

class ChangeShiftRequest {
  final String status;
  final String shiftId;

  ChangeShiftRequest({
    required this.status,
    required this.shiftId,
  });

  Map<String, dynamic> toJson() => {
        "status": status,
        "shift_id": shiftId,
      };
}
