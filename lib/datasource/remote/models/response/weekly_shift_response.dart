import 'dart:convert';

WeeklyShiftResponse weeklyShiftResponseFromJson(String str) =>
    WeeklyShiftResponse.fromJson(json.decode(str));

class WeeklyShiftResponse {
  String? code;
  String? message;
  ShiftData? data;

  WeeklyShiftResponse({this.code, this.message, this.data});

  WeeklyShiftResponse.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? ShiftData.fromJson(json['data']) : null;
  }
}

class ShiftData {
  List<WeeklyShift>? currentWeek;
  List<WeeklyShift>? previousWeek;
  List<WeeklyShift>? nextWeek;

  ShiftData({this.currentWeek, this.previousWeek, this.nextWeek});

  ShiftData.fromJson(Map<String, dynamic> json) {
    if (json['currentWeek'] != null) {
      currentWeek = <WeeklyShift>[];
      json['currentWeek'].forEach((v) {
        currentWeek!.add(WeeklyShift.fromJson(v));
      });
    }
    if (json['previousWeek'] != null) {
      previousWeek = <WeeklyShift>[];
      json['previousWeek'].forEach((v) {
        previousWeek!.add(WeeklyShift.fromJson(v));
      });
    }
    if (json['nextWeek'] != null) {
      nextWeek = <WeeklyShift>[];
      json['nextWeek'].forEach((v) {
        nextWeek!.add(WeeklyShift.fromJson(v));
      });
    }
  }
}

class WeeklyShift {
  int? id;
  String? publishedBy;
  int? shiftId;
  int? jobseekerId;
  int? employerId;
  int? companyId;
  int? industryTypeId;
  int? industryClassificationId;
  String? payType;
  String? salary;
  DateTime? shiftStart;
  DateTime? shiftEnd;
  DateTime? shiftAcceptedOn;
  DateTime? shiftCompletedOn;
  String? shiftStatus;
  String? status;
  String? statusReason;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? jobseekerShiftCheckinDatetime;
  String? jobseekerShiftCheckinPhoto;
  String? jobseekerShiftCheckinLatitude;
  String? jobseekerShiftCheckinLongitude;
  DateTime? jobseekerShiftCheckoutDatetime;
  String? jobseekerShiftCheckoutPhoto;
  String? jobseekerShiftCheckoutLatitude;
  String? jobseekerShiftCheckoutLongitude;
  String? statusChangedType;
  String? jobseekerShiftLatitude;
  String? jobseekerShiftLongitude;
  String? jobseekerShiftRating;
  DateTime? jobseekerShiftRatedOn;
  String? shiftReplacedWith;
  String? notificationSent;
  String? jobseekerShiftBreak;
  String? jobseekerShiftApproval;
  String? checkinTimeUpdated;
  String? checkoutTimeUpdated;
  String? shiftStatusByEmployer;
  String? approvedBySupervisor;
  String? companyName;
  String? supervisorName;
  String? address;
  String? departmentName;
  String? industry;
  String? position;
  String? siteName;
  String? siteShowAddress;
  String? siteCity;
  String? siteAddress;
  String? siteLatitude;
  String? siteLongitude;
  int? masterShiftId;
  String? shiftLatitude;
  String? shiftLongitude;
  String? isShiftAccepted;
  String? shiftBreak;
  String? batch;
  int? workDuration;
  int? shiftDuration;
  String? shiftInterval;

//shift_interval":"daily
  WeeklyShift(
      {this.id,
      this.publishedBy,
      this.shiftId,
      this.jobseekerId,
      this.employerId,
      this.companyId,
      this.industryTypeId,
      this.industryClassificationId,
      this.payType,
      this.salary,
      this.shiftStart,
      this.shiftEnd,
      this.shiftAcceptedOn,
      this.shiftCompletedOn,
      this.shiftStatus,
      this.status,
      this.statusReason,
      this.createdAt,
      this.updatedAt,
      this.jobseekerShiftCheckinDatetime,
      this.jobseekerShiftCheckinPhoto,
      this.jobseekerShiftCheckinLatitude,
      this.jobseekerShiftCheckinLongitude,
      this.jobseekerShiftCheckoutDatetime,
      this.jobseekerShiftCheckoutPhoto,
      this.jobseekerShiftCheckoutLatitude,
      this.jobseekerShiftCheckoutLongitude,
      this.statusChangedType,
      this.jobseekerShiftLatitude,
      this.jobseekerShiftLongitude,
      this.jobseekerShiftRating,
      this.jobseekerShiftRatedOn,
      this.shiftReplacedWith,
      this.notificationSent,
      this.jobseekerShiftBreak,
      this.jobseekerShiftApproval,
      this.checkinTimeUpdated,
      this.checkoutTimeUpdated,
      this.shiftStatusByEmployer,
      this.approvedBySupervisor,
      this.supervisorName,
      this.companyName,
      this.address,
      this.departmentName,
      this.industry,
      this.position,
      this.siteName,
      this.siteShowAddress,
      this.siteAddress,
      this.siteLatitude,
      this.siteLongitude,
      this.masterShiftId,
      this.shiftLatitude,
      this.shiftLongitude,
      this.isShiftAccepted,
      this.shiftBreak,
      this.batch,
      this.siteCity,
      this.workDuration,
      this.shiftInterval,
      this.shiftDuration});

  WeeklyShift.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    publishedBy = json['published_by'];
    supervisorName = json['supervisor_name'];
    shiftId = json['shift_id'];
    jobseekerId = json['jobseeker_id'];
    employerId = json['employer_id'];
    companyId = json['company_id'];
    industryTypeId = json['industry_type_id'];
    industryClassificationId = json['industry_classification_id'];
    payType = json['pay_type'];
    salary = json['salary'];
    shiftStart = json["shift_start"] == null
        ? null
        : DateTime.parse(json["shift_start"]);
    shiftEnd =
        json["shift_end"] == null ? null : DateTime.parse(json["shift_end"]);
    shiftAcceptedOn = json["shift_accepted_on"] == null
        ? null
        : DateTime.parse(json["shift_accepted_on"]);
    shiftCompletedOn = json["shift_completed_on"] == null
        ? null
        : DateTime.parse(json["shift_completed_on"]);
    shiftStatus = json['shift_status'];
    status = json['status'];
    statusReason = json['status_reason'];
    createdAt =
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]);
    updatedAt =
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]);
    jobseekerShiftCheckinDatetime =
        json["jobseeker_shift_checkin_datetime"] == null
            ? null
            : DateTime.parse(json["jobseeker_shift_checkin_datetime"]);
    jobseekerShiftCheckinPhoto = json['jobseeker_shift_checkin_photo'];
    jobseekerShiftCheckinLatitude = json['jobseeker_shift_checkin_latitude'];
    jobseekerShiftCheckinLongitude = json['jobseeker_shift_checkin_longitude'];
    jobseekerShiftCheckoutDatetime =
        json['jobseeker_shift_checkout_datetime'] == null
            ? null
            : DateTime.parse(json["jobseeker_shift_checkout_datetime"]);
    ;
    jobseekerShiftCheckoutPhoto = json['jobseeker_shift_checkout_photo'];
    jobseekerShiftCheckoutLatitude = json['jobseeker_shift_checkout_latitude'];
    jobseekerShiftCheckoutLongitude =
        json['jobseeker_shift_checkout_longitude'];
    statusChangedType = json['status_changed_type'];
    jobseekerShiftLatitude = json['jobseeker_shift_latitude'];
    jobseekerShiftLongitude = json['jobseeker_shift_longitude'];
    jobseekerShiftRating = json['jobseeker_shift_rating'];
    jobseekerShiftRatedOn = json['jobseeker_shift_rated_on'] == null
        ? null
        : DateTime.parse(json["jobseeker_shift_rated_on"]);
    shiftReplacedWith = json['shift_replaced_with'];
    notificationSent = json['notification_sent'];
    jobseekerShiftBreak = json['jobseeker_shift_break'];
    jobseekerShiftApproval = json['jobseeker_shift_approval'];
    checkinTimeUpdated = json['checkin_time_updated'];
    checkoutTimeUpdated = json['checkout_time_updated'];
    shiftStatusByEmployer = json['shift_status_by_employer'];
    approvedBySupervisor = json['approved_by_supervisor'];
    companyName = json['company_name'];
    address = json['address'];
    departmentName = json['department_name'];
    industry = json['industry'];
    position = json['position'];
    siteName = json['site_name'];
    siteShowAddress = json['site_show_address'];
    siteAddress = json['site_address'];
    siteLatitude = json['site_latitude'];
    siteLongitude = json['site_longitude'];
    masterShiftId = json['master_shift_id'];
    shiftLatitude = json['shift_latitude'];
    shiftLongitude = json['shift_longitude'];
    isShiftAccepted = json['is_shift_accepted'];
    shiftBreak = json['shift_break'];
    batch = json['batch'];
    workDuration = json['work_duration'];
    shiftDuration = json['shift_duration'];
    siteCity = json['site_city'];
    shiftInterval = json['shift_interval'];
  }
}
