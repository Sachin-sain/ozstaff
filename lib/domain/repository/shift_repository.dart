import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';

abstract class ShiftRepository {
  Future<Either<Failure, WeeklyShiftResponse>> getWeeklyShifts();
}
