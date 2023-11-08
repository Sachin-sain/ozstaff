import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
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
}
