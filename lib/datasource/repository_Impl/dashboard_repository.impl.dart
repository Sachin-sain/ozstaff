import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/change_shift_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';
import 'package:ozstaff/datasource/remote/models/response/dashboard_response.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/domain/repository/dashboard_repository.dart';

class DashboardRepositoryImpl extends DashboardRepository {
  final _restClient = Get.find<RestClient>();

  @override
  Future<Either<Failure, DashboardResponse>> getDashoard() async {
    try {
      final response = await _restClient.get(url: Apis.dashBoard);
      return Right(dashboardResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }

  @override
  Future<Either<Failure, CommonResponse>> changeShiftStatus(
      ChangeShiftRequest request) async {
    try {
      final response = await _restClient.post(
          url: '${Apis.changeShiftStatus}${request.shiftId}',
          request: request.toJson());
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }

  @override
  Future<Either<Failure, CommonResponse>> changeCheckStart(
      ChangeShiftRequest request) async {
    try {
      final response = await _restClient.post(
          url: '${Apis.upcomingCheckStart}${request.shiftId}',
          request: request.toJson());
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }
}
