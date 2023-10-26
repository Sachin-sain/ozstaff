import 'dart:convert';

ProfileResponse profileResponseFromJson(String str) => ProfileResponse.fromJson(json.decode(str));


class ProfileResponse {
  final String? message;
  final Data? data;

  ProfileResponse({
    this.message,
    this.data,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) => ProfileResponse(
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

}

class Data {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? dob;
  final String? phone;
  final dynamic officePhone;
  final dynamic homePhone;
  final int? employeeType;
  final dynamic profilePhoto;
  final dynamic profileThumb;
  final String? jobseekersLicensesCheck;
  final String? jobseekersCanApply;
  final int? referenceResponse1;
  final int? referenceResponse2;
  final String? jobseekersAssessmentCheck;
  final String? suburb;
  final String? gender;
  final String? nationality;
  final int? yearsInAustralia;
  final String? jobseekersSuccessInterview;
  final dynamic industryTypeType;
  final dynamic industryClassificationTitle;
  final dynamic latitude;
  final dynamic longitude;
  final String? profilePhotoUrl;
  final int? jobseekerRatings;
  final List<dynamic>? skills;
  final ProcessStatus? processStatus;
  final dynamic bankDetails;

  Data({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.dob,
    this.phone,
    this.officePhone,
    this.homePhone,
    this.employeeType,
    this.profilePhoto,
    this.profileThumb,
    this.jobseekersLicensesCheck,
    this.jobseekersCanApply,
    this.referenceResponse1,
    this.referenceResponse2,
    this.jobseekersAssessmentCheck,
    this.suburb,
    this.gender,
    this.nationality,
    this.yearsInAustralia,
    this.jobseekersSuccessInterview,
    this.industryTypeType,
    this.industryClassificationTitle,
    this.latitude,
    this.longitude,
    this.profilePhotoUrl,
    this.jobseekerRatings,
    this.skills,
    this.processStatus,
    this.bankDetails,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    dob: json["dob"],
    phone: json["phone"],
    officePhone: json["office_phone"],
    homePhone: json["home_phone"],
    employeeType: json["employee_type"],
    profilePhoto: json["profile_photo"],
    profileThumb: json["profile_thumb"],
    jobseekersLicensesCheck: json["jobseekers_licenses_check"],
    jobseekersCanApply: json["jobseekers_can_apply"],
    referenceResponse1: json["reference_response_1"],
    referenceResponse2: json["reference_response_2"],
    jobseekersAssessmentCheck: json["jobseekers_assessment_check"],
    suburb: json["suburb"],
    gender: json["gender"],
    nationality: json["nationality"],
    yearsInAustralia: json["years_in_australia"],
    jobseekersSuccessInterview: json["jobseekers_success_interview"],
    industryTypeType: json["industry_type_type"],
    industryClassificationTitle: json["industry_classification_title"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    profilePhotoUrl: json["profile_photo_url"],
    jobseekerRatings: json["jobseekerRatings"],
    skills: json["skills"] == null ? [] : List<dynamic>.from(json["skills"]!.map((x) => x)),
    processStatus: json["process_status"] == null ? null : ProcessStatus.fromJson(json["process_status"]),
    bankDetails: json["bank_details"],
  );

}

class ProcessStatus {
  final int? registrationStatus;
  final int? applicationStatus;
  final int? assessmentStatus;
  final int? interviewStatus;
  final int? bankStatus;
  final int? referenceStatus;

  ProcessStatus({
    this.registrationStatus,
    this.applicationStatus,
    this.assessmentStatus,
    this.interviewStatus,
    this.bankStatus,
    this.referenceStatus,
  });

  factory ProcessStatus.fromJson(Map<String, dynamic> json) => ProcessStatus(
    registrationStatus: json["registration_status"],
    applicationStatus: json["application_status"],
    assessmentStatus: json["assessment_status"],
    interviewStatus: json["interview_status"],
    bankStatus: json["bank_status"],
    referenceStatus: json["reference_status"],
  );

}
