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
  final List<WeeklyShift>? shiftRequest;
  final WeeklyShift? upcomingShifts;
  final WeeklyShift? ongoingShift;
  final WeeklyShift? nextShift;
  final int? hoursWorked;
  final int? totalHours;

  DashboardData({
    this.shiftRequest,
    this.upcomingShifts,
    this.ongoingShift,
    this.nextShift,
    this.hoursWorked,
    this.totalHours,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) => DashboardData(
        hoursWorked: json['hours_worked'],
        totalHours: json['total_hours'],
        shiftRequest: json["shift_requests"] == null
            ? []
            : List<WeeklyShift>.from(
                json["shift_requests"]!.map((x) => WeeklyShift.fromJson(x)),
              ),
        upcomingShifts: json["upcoming_shifts"] == null
            ? null
            : WeeklyShift.fromJson(json["upcoming_shifts"]),
        ongoingShift: json["on_going_Shifts"] == null
            ? null
            : WeeklyShift.fromJson(json["on_going_Shifts"]),
        nextShift: json["next_shift"] == null
            ? null
            : WeeklyShift.fromJson(json["next_shift"]),
      );
}
