import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/profile_response.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final _restClient = Get.find<RestClient>();
  @override
  Future<Either<Failure, ProfileResponse>> getProfile() async {
    try {
      final response = await _restClient.get(url: Apis.profile);
      return Right(profileResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }
}
