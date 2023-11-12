import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/change_shift_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';
import 'package:ozstaff/datasource/remote/models/response/dashboard_response.dart';

abstract class DashboardRepository {
  Future<Either<Failure, DashboardResponse>> getDashoard();
  Future<Either<Failure, CommonResponse>> changeShiftStatus(
      ChangeShiftRequest request);
  Future<Either<Failure, CommonResponse>> changeCheckStart(
      ChangeShiftRequest request);
}
