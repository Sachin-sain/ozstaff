import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/domain/repository/shift_repository.dart';

class ShiftsRepositoryImpl extends ShiftRepository {
  final _restClient = Get.find<RestClient>();

  @override
  Future<Either<Failure, WeeklyShiftResponse>> getWeeklyShifts() async {
    try {
      final response = await _restClient.get(url: Apis.getWeekShifts);
      return Right(weeklyShiftResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }
}
