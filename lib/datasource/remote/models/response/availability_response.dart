// To parse this JSON data, do
//
//     final availabilityResponse = availabilityResponseFromJson(jsonString);

import 'dart:convert';

AvailabilityResponse availabilityResponseFromJson(String str) => AvailabilityResponse.fromJson(json.decode(str));


class AvailabilityResponse {
  final String? message;
  final Data? data;

  AvailabilityResponse({
    this.message,
    this.data,
  });

  factory AvailabilityResponse.fromJson(Map<String, dynamic> json) => AvailabilityResponse(
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

}

class Data {
  final int? id;
  final String? hear;
  final dynamic username;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? password;
  final dynamic encodePassword;
  final String? phone;
  final dynamic officePhone;
  final dynamic homePhone;
  final dynamic fax;
  final String? address;
  final dynamic address1;
  final String? suburb;
  final String? pin;
  final String? state;
  final String? country;
  final dynamic city;
  final dynamic latitude;
  final dynamic longitude;
  final dynamic profilePhoto;
  final dynamic profileThumb;
  final dynamic totalWorkExperience;
  final dynamic defaultResume;
  final int? employeeType;
  final dynamic employeeCategory;
  final dynamic languagesSpoken;
  final dynamic profileTagLine;
  final dynamic profileSummary;
  final dynamic selfDescription;
  final dynamic role;
  final dynamic resumeHeadlines;
  final dynamic noticePeriod;
  final dynamic willingToChange;
  final dynamic coverLetter;
  final dynamic objectives;
  final String? profileStatus;
  final int? profileComplete;
  final String? emailVerified;
  final String? phoneVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? gender;
  final DateTime? dob;
  final dynamic emergencyContactPerson;
  final dynamic emergencyContactNumber;
  final String? nationality;
  final String? residentialStatusId;
  final String? residentialStatusOther;
  final String? visaTypeId;
  final String? visaTypeOther;
  final String? visaNo;
  final String? passportNo;
  final DateTime? visaIssuedDate;
  final DateTime? visaExpiryDate;
  final dynamic passportExpiryDate;
  final int? visaStatus;
  final dynamic visaChanged;
  final int? yearsInAustralia;
  final String? jobseekersLicensesCheck;
  final String? jobseekersGeneralAuthorizationsCheck;
  final String? jobseekersCriminalBackgroundCheck;
  final String? jobseekersWorkDeclarationsCheck;
  final String? jobseekersAssessmentCheck;
  final int? jobseekersAssessmentCheckDefaultSuccess;
  final String? hash;
  final String? jobseekersCanApply;
  final int? industryType;
  final int? industryClassification;
  final dynamic emergencyContactRelation;
  final int? referenceResponse1;
  final int? referenceResponse2;
  final String? jobseekersSuccessInterview;
  final String? jobseekersEmployeeApplicationLink;
  final String? jobseekersReferenceLink;
  final String? jobseekersAssessmentLink;
  final String? jobActiveProviderStatus;
  final dynamic jobActiveProviderSubmittedOn;
  final dynamic providerName;
  final dynamic location;
  final String? welcomeEmailStatus;
  final dynamic reasonToActions;
  final String? suspendedEmailStatus;
  final dynamic suspendedEmailDate;
  final dynamic jobseekerPreferredLocation;
  final int? jobseekerIdTotalPoints;
  final String? otp;
  final dynamic userClass;
  final dynamic preferredCity;
  final String? sendEmailErrorSubject;
  final String? sendEmailErrorMessage;
  final DateTime? sendEmailErrorDate;
  final String? token;
  final List<AvailabilityReason>? availabilityReason;
  final String? deviceToken;
  final String? deviceType;
  final String? firebaseUid;
  final String? subscriptionStatus;
  final dynamic jobseekerHash;
  final String? communicationStatus;
  final dynamic reasonId;
  final dynamic hearingSubmittedOn;
  final dynamic vaccinated12Month;
  final dynamic jobseekerDoseAppointment;
  final dynamic jobseekerDose1Id;
  final dynamic jobseekerDose2Id;
  final dynamic jobseekerBoosterDose;
  final dynamic jobseekerBoosterDoseDate;
  final int? jobseekerBoosterStatus;
  final dynamic jobActiveProviderSignatureType;
  final dynamic jobActiveProviderSignature;
  final dynamic jobActiveProviderSignatureImage;
  final String? acelleSynced;
  final String? completedAcelleSynced;
  final DateTime? completedAcelleLastCheck;
  final String? accountStatus;
  final dynamic accountBlockedOn;
  final int? loginAttempt;
  final dynamic lastChatMessage;
  final String? profilePhotoUrl;
  final dynamic shifts;
  final int? notificationCount;
  final int? haveNotification;

  Data({
    this.id,
    this.hear,
    this.username,
    this.firstName,
    this.lastName,
    this.email,
    this.password,
    this.encodePassword,
    this.phone,
    this.officePhone,
    this.homePhone,
    this.fax,
    this.address,
    this.address1,
    this.suburb,
    this.pin,
    this.state,
    this.country,
    this.city,
    this.latitude,
    this.longitude,
    this.profilePhoto,
    this.profileThumb,
    this.totalWorkExperience,
    this.defaultResume,
    this.employeeType,
    this.employeeCategory,
    this.languagesSpoken,
    this.profileTagLine,
    this.profileSummary,
    this.selfDescription,
    this.role,
    this.resumeHeadlines,
    this.noticePeriod,
    this.willingToChange,
    this.coverLetter,
    this.objectives,
    this.profileStatus,
    this.profileComplete,
    this.emailVerified,
    this.phoneVerified,
    this.createdAt,
    this.updatedAt,
    this.gender,
    this.dob,
    this.emergencyContactPerson,
    this.emergencyContactNumber,
    this.nationality,
    this.residentialStatusId,
    this.residentialStatusOther,
    this.visaTypeId,
    this.visaTypeOther,
    this.visaNo,
    this.passportNo,
    this.visaIssuedDate,
    this.visaExpiryDate,
    this.passportExpiryDate,
    this.visaStatus,
    this.visaChanged,
    this.yearsInAustralia,
    this.jobseekersLicensesCheck,
    this.jobseekersGeneralAuthorizationsCheck,
    this.jobseekersCriminalBackgroundCheck,
    this.jobseekersWorkDeclarationsCheck,
    this.jobseekersAssessmentCheck,
    this.jobseekersAssessmentCheckDefaultSuccess,
    this.hash,
    this.jobseekersCanApply,
    this.industryType,
    this.industryClassification,
    this.emergencyContactRelation,
    this.referenceResponse1,
    this.referenceResponse2,
    this.jobseekersSuccessInterview,
    this.jobseekersEmployeeApplicationLink,
    this.jobseekersReferenceLink,
    this.jobseekersAssessmentLink,
    this.jobActiveProviderStatus,
    this.jobActiveProviderSubmittedOn,
    this.providerName,
    this.location,
    this.welcomeEmailStatus,
    this.reasonToActions,
    this.suspendedEmailStatus,
    this.suspendedEmailDate,
    this.jobseekerPreferredLocation,
    this.jobseekerIdTotalPoints,
    this.otp,
    this.userClass,
    this.preferredCity,
    this.sendEmailErrorSubject,
    this.sendEmailErrorMessage,
    this.sendEmailErrorDate,
    this.token,
    this.availabilityReason,
    this.deviceToken,
    this.deviceType,
    this.firebaseUid,
    this.subscriptionStatus,
    this.jobseekerHash,
    this.communicationStatus,
    this.reasonId,
    this.hearingSubmittedOn,
    this.vaccinated12Month,
    this.jobseekerDoseAppointment,
    this.jobseekerDose1Id,
    this.jobseekerDose2Id,
    this.jobseekerBoosterDose,
    this.jobseekerBoosterDoseDate,
    this.jobseekerBoosterStatus,
    this.jobActiveProviderSignatureType,
    this.jobActiveProviderSignature,
    this.jobActiveProviderSignatureImage,
    this.acelleSynced,
    this.completedAcelleSynced,
    this.completedAcelleLastCheck,
    this.accountStatus,
    this.accountBlockedOn,
    this.loginAttempt,
    this.lastChatMessage,
    this.profilePhotoUrl,
    this.shifts,
    this.notificationCount,
    this.haveNotification,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    hear: json["hear"],
    username: json["username"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    password: json["password"],
    encodePassword: json["encode_password"],
    phone: json["phone"],
    officePhone: json["office_phone"],
    homePhone: json["home_phone"],
    fax: json["fax"],
    address: json["address"],
    address1: json["address1"],
    suburb: json["suburb"],
    pin: json["pin"],
    state: json["state"],
    country: json["country"],
    city: json["city"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    profilePhoto: json["profile_photo"],
    profileThumb: json["profile_thumb"],
    totalWorkExperience: json["total_work_experience"],
    defaultResume: json["default_resume"],
    employeeType: json["employee_type"],
    employeeCategory: json["employee_category"],
    languagesSpoken: json["languages_spoken"],
    profileTagLine: json["profile_tag_line"],
    profileSummary: json["profile_summary"],
    selfDescription: json["self_description"],
    role: json["role"],
    resumeHeadlines: json["resume_headlines"],
    noticePeriod: json["notice_period"],
    willingToChange: json["willing_to_change"],
    coverLetter: json["cover_letter"],
    objectives: json["objectives"],
    profileStatus: json["profile_status"],
    profileComplete: json["profile_complete"],
    emailVerified: json["email_verified"],
    phoneVerified: json["phone_verified"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    gender: json["gender"],
    dob: json["dob"] == null ? null : DateTime.parse(json["dob"]),
    emergencyContactPerson: json["emergency_contact_person"],
    emergencyContactNumber: json["emergency_contact_number"],
    nationality: json["nationality"],
    residentialStatusId: json["residential_status_id"],
    residentialStatusOther: json["residential_status_other"],
    visaTypeId: json["visa_type_id"],
    visaTypeOther: json["visa_type_other"],
    visaNo: json["visa_no"],
    passportNo: json["passport_no"],
    visaIssuedDate: json["visa_issued_date"] == null ? null : DateTime.parse(json["visa_issued_date"]),
    visaExpiryDate: json["visa_expiry_date"] == null ? null : DateTime.parse(json["visa_expiry_date"]),
    passportExpiryDate: json["passport_expiry_date"],
    visaStatus: json["visa_status"],
    visaChanged: json["visa_changed"],
    yearsInAustralia: json["years_in_australia"],
    jobseekersLicensesCheck: json["jobseekers_licenses_check"],
    jobseekersGeneralAuthorizationsCheck: json["jobseekers_general_authorizations_check"],
    jobseekersCriminalBackgroundCheck: json["jobseekers_criminal_background_check"],
    jobseekersWorkDeclarationsCheck: json["jobseekers_work_declarations_check"],
    jobseekersAssessmentCheck: json["jobseekers_assessment_check"],
    jobseekersAssessmentCheckDefaultSuccess: json["jobseekers_assessment_check_default_success"],
    hash: json["hash"],
    jobseekersCanApply: json["jobseekers_can_apply"],
    industryType: json["industry_type"],
    industryClassification: json["industry_classification"],
    emergencyContactRelation: json["emergency_contact_relation"],
    referenceResponse1: json["reference_response_1"],
    referenceResponse2: json["reference_response_2"],
    jobseekersSuccessInterview: json["jobseekers_success_interview"],
    jobseekersEmployeeApplicationLink: json["jobseekers_employee_application_link"],
    jobseekersReferenceLink: json["jobseekers_reference_link"],
    jobseekersAssessmentLink: json["jobseekers_assessment_link"],
    jobActiveProviderStatus: json["job_active_provider_status"],
    jobActiveProviderSubmittedOn: json["job_active_provider_submitted_on"],
    providerName: json["provider_name"],
    location: json["location"],
    welcomeEmailStatus: json["welcome_email_status"],
    reasonToActions: json["reason_to_actions"],
    suspendedEmailStatus: json["suspendedEmailStatus"],
    suspendedEmailDate: json["suspendedEmailDate"],
    jobseekerPreferredLocation: json["jobseeker_preferred_location"],
    jobseekerIdTotalPoints: json["jobseeker_id_total_points"],
    otp: json["otp"],
    userClass: json["user_class"],
    preferredCity: json["preferred_city"],
    sendEmailErrorSubject: json["send_email_error_subject"],
    sendEmailErrorMessage: json["send_email_error_message"],
    sendEmailErrorDate: json["send_email_error_date"] == null ? null : DateTime.parse(json["send_email_error_date"]),
    token: json["token"],
    availabilityReason: json["availability_reason"] == null ? [] : List<AvailabilityReason>.from(json["availability_reason"]!.map((x) => AvailabilityReason.fromJson(x))),
    deviceToken: json["device_token"],
    deviceType: json["device_type"],
    firebaseUid: json["firebase_uid"],
    subscriptionStatus: json["subscription_status"],
    jobseekerHash: json["jobseeker_hash"],
    communicationStatus: json["communication_status"],
    reasonId: json["reason_id"],
    hearingSubmittedOn: json["hearing_submitted_on"],
    vaccinated12Month: json["vaccinated_12_month"],
    jobseekerDoseAppointment: json["jobseeker_dose_appointment"],
    jobseekerDose1Id: json["jobseeker_dose1_id"],
    jobseekerDose2Id: json["jobseeker_dose2_id"],
    jobseekerBoosterDose: json["jobseeker_booster_dose"],
    jobseekerBoosterDoseDate: json["jobseeker_booster_dose_date"],
    jobseekerBoosterStatus: json["jobseeker_booster_status"],
    jobActiveProviderSignatureType: json["job_active_provider_signature_type"],
    jobActiveProviderSignature: json["job_active_provider_signature"],
    jobActiveProviderSignatureImage: json["job_active_provider_signature_image"],
    acelleSynced: json["acelle_synced"],
    completedAcelleSynced: json["completed_acelle_synced"],
    completedAcelleLastCheck: json["completed_acelle_last_check"] == null ? null : DateTime.parse(json["completed_acelle_last_check"]),
    accountStatus: json["account_status"],
    accountBlockedOn: json["account_blocked_on"],
    loginAttempt: json["login_attempt"],
    lastChatMessage: json["last_chat_message"],
    profilePhotoUrl: json["profile_photo_url"],
    shifts: json["shifts"],
    notificationCount: json["notification_count"],
    haveNotification: json["have_notification"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "hear": hear,
    "username": username,
    "first_name": firstName,
    "last_name": lastName,
    "email": email,
    "password": password,
    "encode_password": encodePassword,
    "phone": phone,
    "office_phone": officePhone,
    "home_phone": homePhone,
    "fax": fax,
    "address": address,
    "address1": address1,
    "suburb": suburb,
    "pin": pin,
    "state": state,
    "country": country,
    "city": city,
    "latitude": latitude,
    "longitude": longitude,
    "profile_photo": profilePhoto,
    "profile_thumb": profileThumb,
    "total_work_experience": totalWorkExperience,
    "default_resume": defaultResume,
    "employee_type": employeeType,
    "employee_category": employeeCategory,
    "languages_spoken": languagesSpoken,
    "profile_tag_line": profileTagLine,
    "profile_summary": profileSummary,
    "self_description": selfDescription,
    "role": role,
    "resume_headlines": resumeHeadlines,
    "notice_period": noticePeriod,
    "willing_to_change": willingToChange,
    "cover_letter": coverLetter,
    "objectives": objectives,
    "profile_status": profileStatus,
    "profile_complete": profileComplete,
    "email_verified": emailVerified,
    "phone_verified": phoneVerified,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "gender": gender,
    "dob": "${dob!.year.toString().padLeft(4, '0')}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}",
    "emergency_contact_person": emergencyContactPerson,
    "emergency_contact_number": emergencyContactNumber,
    "nationality": nationality,
    "residential_status_id": residentialStatusId,
    "residential_status_other": residentialStatusOther,
    "visa_type_id": visaTypeId,
    "visa_type_other": visaTypeOther,
    "visa_no": visaNo,
    "passport_no": passportNo,
    "visa_issued_date": "${visaIssuedDate!.year.toString().padLeft(4, '0')}-${visaIssuedDate!.month.toString().padLeft(2, '0')}-${visaIssuedDate!.day.toString().padLeft(2, '0')}",
    "visa_expiry_date": "${visaExpiryDate!.year.toString().padLeft(4, '0')}-${visaExpiryDate!.month.toString().padLeft(2, '0')}-${visaExpiryDate!.day.toString().padLeft(2, '0')}",
    "passport_expiry_date": passportExpiryDate,
    "visa_status": visaStatus,
    "visa_changed": visaChanged,
    "years_in_australia": yearsInAustralia,
    "jobseekers_licenses_check": jobseekersLicensesCheck,
    "jobseekers_general_authorizations_check": jobseekersGeneralAuthorizationsCheck,
    "jobseekers_criminal_background_check": jobseekersCriminalBackgroundCheck,
    "jobseekers_work_declarations_check": jobseekersWorkDeclarationsCheck,
    "jobseekers_assessment_check": jobseekersAssessmentCheck,
    "jobseekers_assessment_check_default_success": jobseekersAssessmentCheckDefaultSuccess,
    "hash": hash,
    "jobseekers_can_apply": jobseekersCanApply,
    "industry_type": industryType,
    "industry_classification": industryClassification,
    "emergency_contact_relation": emergencyContactRelation,
    "reference_response_1": referenceResponse1,
    "reference_response_2": referenceResponse2,
    "jobseekers_success_interview": jobseekersSuccessInterview,
    "jobseekers_employee_application_link": jobseekersEmployeeApplicationLink,
    "jobseekers_reference_link": jobseekersReferenceLink,
    "jobseekers_assessment_link": jobseekersAssessmentLink,
    "job_active_provider_status": jobActiveProviderStatus,
    "job_active_provider_submitted_on": jobActiveProviderSubmittedOn,
    "provider_name": providerName,
    "location": location,
    "welcome_email_status": welcomeEmailStatus,
    "reason_to_actions": reasonToActions,
    "suspendedEmailStatus": suspendedEmailStatus,
    "suspendedEmailDate": suspendedEmailDate,
    "jobseeker_preferred_location": jobseekerPreferredLocation,
    "jobseeker_id_total_points": jobseekerIdTotalPoints,
    "otp": otp,
    "user_class": userClass,
    "preferred_city": preferredCity,
    "send_email_error_subject": sendEmailErrorSubject,
    "send_email_error_message": sendEmailErrorMessage,
    "send_email_error_date": "${sendEmailErrorDate!.year.toString().padLeft(4, '0')}-${sendEmailErrorDate!.month.toString().padLeft(2, '0')}-${sendEmailErrorDate!.day.toString().padLeft(2, '0')}",
    "token": token,
    "availability_reason": availabilityReason == null ? [] : List<dynamic>.from(availabilityReason!.map((x) => x.toJson())),
    "device_token": deviceToken,
    "device_type": deviceType,
    "firebase_uid": firebaseUid,
    "subscription_status": subscriptionStatus,
    "jobseeker_hash": jobseekerHash,
    "communication_status": communicationStatus,
    "reason_id": reasonId,
    "hearing_submitted_on": hearingSubmittedOn,
    "vaccinated_12_month": vaccinated12Month,
    "jobseeker_dose_appointment": jobseekerDoseAppointment,
    "jobseeker_dose1_id": jobseekerDose1Id,
    "jobseeker_dose2_id": jobseekerDose2Id,
    "jobseeker_booster_dose": jobseekerBoosterDose,
    "jobseeker_booster_dose_date": jobseekerBoosterDoseDate,
    "jobseeker_booster_status": jobseekerBoosterStatus,
    "job_active_provider_signature_type": jobActiveProviderSignatureType,
    "job_active_provider_signature": jobActiveProviderSignature,
    "job_active_provider_signature_image": jobActiveProviderSignatureImage,
    "acelle_synced": acelleSynced,
    "completed_acelle_synced": completedAcelleSynced,
    "completed_acelle_last_check": completedAcelleLastCheck?.toIso8601String(),
    "account_status": accountStatus,
    "account_blocked_on": accountBlockedOn,
    "login_attempt": loginAttempt,
    "last_chat_message": lastChatMessage,
    "profile_photo_url": profilePhotoUrl,
    "shifts": shifts,
    "notification_count": notificationCount,
    "have_notification": haveNotification,
  };
}

class AvailabilityReason {
  final String? reasonName;

  AvailabilityReason({
    this.reasonName,
  });

  factory AvailabilityReason.fromJson(Map<String, dynamic> json) => AvailabilityReason(
    reasonName: json["reason_name"],
  );

  Map<String, dynamic> toJson() => {
    "reason_name": reasonName,
  };
}
