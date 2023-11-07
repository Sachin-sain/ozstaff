import 'dart:convert';

JobsResponse jobsResponseFromJson(String str) =>
    JobsResponse.fromJson(json.decode(str));

class JobsResponse {
  final String? message;
  final List<Job>? data;

  JobsResponse({
    this.message,
    this.data,
  });

  factory JobsResponse.fromJson(Map<String, dynamic> json) => JobsResponse(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Job>.from(json["data"]!.map((x) => Job.fromJson(x))),
      );
}

class Job {
  final int? jobId;
  final String? title;
  final dynamic jobType;
  final int? minSalary;
  final int? maxSalary;
  final DateTime? publishDate;
  final String? shortDescription;
  final String? referenceNo;
  final String? payType;
  final String? description;
  final int? industryType;
  final int? industryClassification;
  final String? locationName;
  final String? locationLatitude;
  final String? locationLongitude;
  final String? type;
  final String? positionName;
  final String? createdDate;
  final String? publishedOn;
  final int? priority;
  final String? tenure;

  String? jobApplicantStatus;

  Job({
    this.jobId,
    this.title,
    this.jobType,
    this.minSalary,
    this.maxSalary,
    this.publishDate,
    this.shortDescription,
    this.referenceNo,
    this.payType,
    this.description,
    this.industryType,
    this.industryClassification,
    this.locationName,
    this.locationLatitude,
    this.locationLongitude,
    this.type,
    this.positionName,
    this.createdDate,
    this.publishedOn,
    this.priority,
    this.jobApplicantStatus,
    this.tenure,
  });

  factory Job.fromJson(Map<String, dynamic> json) => Job(
        jobId: json["job_id"],
        title: json["title"],
        jobType: json["job_type"],
        minSalary: json["min_salary"],
        maxSalary: json["max_salary"],
        publishDate: json["publish_date"] == null
            ? null
            : DateTime.parse(json["publish_date"]),
        shortDescription: json["short_description"],
        referenceNo: json["reference_no"],
        payType: json["pay_type"],
        description: json["description"],
        industryType: json["industry_type"],
        industryClassification: json["industry_classification"],
        locationName: json["location_name"],
        locationLatitude: json["location_latitude"],
        locationLongitude: json["location_longitude"],
        type: json["type"],
        positionName: json["position_name"],
        createdDate: json["created_date"],
        publishedOn: json["published_on"],
        priority: json["priority"],
        jobApplicantStatus: json["job_applicant_status"],
        tenure: json["tenure"],
      );
}
