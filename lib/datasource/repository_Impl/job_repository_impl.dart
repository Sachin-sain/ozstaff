import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/job_apply_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/domain/repository/job_repository.dart';

class JobRepositoryImpl implements JobRepository {
  final _restClient = Get.find<RestClient>();

  @override
  Future<Either<Failure, JobsResponse>> jobs() async {
    try {
      final response =
          await _restClient.post(url: Apis.similarJobs, request: {});
      return Right(jobsResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }

  @override
  Future<Either<Failure, CommonResponse>> applyjob(
      JobApplyRequest request) async {
    try {
      final response =
          await _restClient.post(url: Apis.applyJob, request: request.toJson());
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }
}
