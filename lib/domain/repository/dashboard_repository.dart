import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/dashboard_response.dart';

abstract class DashboardRepository {
  Future<Either<Failure, DashboardResponse>> getDashoard();
}
