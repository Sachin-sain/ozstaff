import 'dart:convert';

String attendenceRequestToJson(AttendenceRequest data) =>
    json.encode(data.toJson());

class AttendenceRequest {
  final String jobseekarShiftId;
  final String shiftStatus;
  final String latitude;
  final String longitude;
  final String photo;

  AttendenceRequest({
    required this.jobseekarShiftId,
    required this.shiftStatus,
    required this.latitude,
    required this.longitude,
    required this.photo,
  });

  Map<String, dynamic> toJson() => {
        'jobseeker_shift_id': jobseekarShiftId,
        'shift_status': shiftStatus, //checkout/checkin
        'latitude': latitude,
        'longitude': longitude,
        'photo': photo,
      };
}
