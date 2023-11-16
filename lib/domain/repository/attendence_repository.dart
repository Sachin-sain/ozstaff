import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/attendence_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';

abstract class AttendenceRepository {
  Future<Either<Failure, CommonResponse>> postAttendence(
      AttendenceRequest attendenceRequest);
}
