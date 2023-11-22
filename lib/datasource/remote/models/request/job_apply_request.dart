import 'dart:convert';

String jobApplyRequestToJson(JobApplyRequest data) =>
    json.encode(data.toJson());

class JobApplyRequest {
  final String jobId;
  final String? status;

  JobApplyRequest({
    required this.jobId,
     this.status
  });

  Map<String, dynamic> toJson() => {
        "job_id": jobId,
        "status" : status
      };
}
