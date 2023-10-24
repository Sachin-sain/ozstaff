import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/report_types_response.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/domain/repository/report_repository.dart';

class ReportRepositoryImpl implements ReportRepository {
  final _restClient = Get.find<RestClient>();

  @override
  Future<Either<Failure, ReportTypesResponse>> reportTypes() async {
    try {
      final response = await _restClient.get(url: Apis.reportTypes);
      return Right(reportTypesResponseFromJson(response));
    }on ApiException catch (e){
      return Left(ServerFailure(e.message, e.type));
    }
  }
}