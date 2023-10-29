import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/job_apply_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';

abstract class JobRepository {
  Future<Either<Failure, JobsResponse>> jobs();
  Future<Either<Failure, CommonResponse>> applyjob(JobApplyRequest request);
}
