import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/report_types_response.dart';

abstract class ReportRepository {
  Future<Either<Failure, ReportTypesResponse>> reportTypes();
}