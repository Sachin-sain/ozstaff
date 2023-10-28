
import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';

abstract class JobRepository {
  Future<Either<Failure,JobsResponse>> jobs();
}