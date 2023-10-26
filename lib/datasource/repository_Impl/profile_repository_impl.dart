
import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/profile_response.dart';
import 'package:ozstaff/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  @override
  Future<Either<Failure, ProfileResponse>> getProfile() {
   try{} on ApiException catch (e) {
     return Left(ServerFailure(e.message,e.type));
   }
  }

}