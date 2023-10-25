
import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/availability_request.dart';
import 'package:ozstaff/datasource/remote/models/response/availability_response.dart';

abstract class HomeRepository {
  Future<Either<Failure,AvailabilityResponse>> changeAvailability(AvailabilityRequest availabilityRequest);
}