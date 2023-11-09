import 'dart:convert';

import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';

DashboardResponse dashboardResponseFromJson(String str) =>
    DashboardResponse.fromJson(json.decode(str));

class DashboardResponse {
  final String? message;
  final String? code;
  final DashboardData? data;

  DashboardResponse({this.message, this.data, this.code});

  factory DashboardResponse.fromJson(Map<String, dynamic> json) =>
      DashboardResponse(
        message: json["message"],
        data: DashboardData.fromJson(json["data"]),
      );
}

class DashboardData {
  final List<RequestedShift>? shiftRequest;
  final List<RequestedShift>? upcomingShifts;
  final List<RequestedShift>? ongoingShift;
  final List<RequestedShift>? nextShift;

  DashboardData(
      {this.shiftRequest,
      this.upcomingShifts,
      this.ongoingShift,
      this.nextShift});

  factory DashboardData.fromJson(Map<String, dynamic> json) => DashboardData(
        shiftRequest: json["shift_requests"] == null
            ? []
            : List<RequestedShift>.from(
                json["shift_requests"]!.map((x) => RequestedShift.fromJson(x)),
              ),
        upcomingShifts: json["upcoming_shifts"] == null
            ? []
            : List<RequestedShift>.from(
                json["upcoming_shifts"]!.map((x) => RequestedShift.fromJson(x)),
              ),
        ongoingShift: json["on_going_Shifts"] == null
            ? []
            : List<RequestedShift>.from(
                json["on_going_Shifts"]!.map((x) => RequestedShift.fromJson(x)),
              ),
        nextShift: json["next_shift"] == null
            ? []
            : List<RequestedShift>.from(
                json["next_shift"]!.map((x) => RequestedShift.fromJson(x)),
              ),
      );
}

class RequestedShift {
  final int? id;
  final String? companyName;
  final String? address;
  final String? departmentName;
  final String? industry;
  final String? position;
  final String? siteName;
  final String? siteShowAddress;
  final String? siteLatitude;
  final String? siteLongitude;
  final int? masterShiftId;
  final DateTime? shiftStart;
  final DateTime? shiftEnd;
  final String? shiftLatitude;
  final String? shiftLongitude;
  final String? status;
  final String? isShiftAccepted;
  final DateTime? createdDate;
  final DateTime? updatedAt;
  final String? shiftBreak;
  final String? batch;
  final int? workDuration;

  RequestedShift({
    this.id,
    this.companyName,
    this.address,
    this.departmentName,
    this.industry,
    this.position,
    this.siteName,
    this.siteShowAddress,
    this.siteLatitude,
    this.siteLongitude,
    this.masterShiftId,
    this.shiftStart,
    this.shiftEnd,
    this.shiftLatitude,
    this.shiftLongitude,
    this.status,
    this.isShiftAccepted,
    this.createdDate,
    this.updatedAt,
    this.shiftBreak,
    this.workDuration,
    this.batch,
  });

  factory RequestedShift.fromJson(Map<String, dynamic> json) => RequestedShift(
        id: json["id"],
        companyName: json["company_name"],
        address: json["address"],
        departmentName: json["department_name"],
        industry: json["industry"],
        position: json["position"],
        siteName: json["site_name"],
        siteShowAddress: json["site_show_address"],
        siteLatitude: json["site_latitude"],
        siteLongitude: json["site_longitude"],
        masterShiftId: json["master_shift_id"],
        shiftStart: json["shift_start"] == null
            ? null
            : DateTime.parse(json["shift_start"]),
        shiftEnd: json["shift_end"] == null
            ? null
            : DateTime.parse(json["shift_end"]),
        createdDate: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        shiftLatitude: json["shift_latitude"],
        shiftLongitude: json["shift_longitude"],
        status: json["status"],
        isShiftAccepted: json["is_shift_accepted"],
        shiftBreak: json["shift_break"],
        workDuration: json["work_duration"],
        batch: json["batch"],
      );
}
