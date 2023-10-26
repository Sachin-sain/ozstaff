import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/profile_response.dart';

abstract class ProfileRepository {
  Future<Either<Failure,ProfileResponse>> getProfile();
}