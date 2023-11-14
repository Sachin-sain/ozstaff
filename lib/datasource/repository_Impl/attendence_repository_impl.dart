import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/attendence_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/domain/repository/attendence_repository.dart';

class AttendenceRepositoryImpl implements AttendenceRepository {
  final _restClient = Get.find<RestClient>();

  @override
  Future<Either<Failure, CommonResponse>> postAttendence(
      AttendenceRequest attendenceRequest) async {
    try {
      final response = await _restClient.post(
          url: Apis.clockIn, request: attendenceRequest.toJson());
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }
}
