import 'dart:convert';

String jobApplyRequestToJson(JobApplyRequest data) =>
    json.encode(data.toJson());

class JobApplyRequest {
  final String jobId;

  JobApplyRequest({
    required this.jobId,
  });

  Map<String, dynamic> toJson() => {
        "job_id": jobId,
      };
}
