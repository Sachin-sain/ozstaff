
import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/availability_request.dart';
import 'package:ozstaff/datasource/remote/models/request/notification_request.dart';
import 'package:ozstaff/datasource/remote/models/response/availability_response.dart';
import 'package:ozstaff/datasource/remote/models/response/notification_response.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/domain/repository/home_repository.dart';

class HomeRepositoryImpl extends HomeRepository {
  final _restClient = Get.find<RestClient>();

  @override
  Future<Either<Failure, AvailabilityResponse>> changeAvailability(AvailabilityRequest availabilityRequest) async {
    try{
      final response = await _restClient.post(url: Apis.changeAvailabiltiy, request: availabilityRequest.toJson());
      return Right(availabilityResponseFromJson(response));
    }on ApiException catch (e) {
      return Left(ServerFailure(e.message,e.type));
    }
  }

  @override
  Future<Either<Failure, NotificationResponse>> getNotification(NotificationRequest notificationRequest) async {
    try{
      final response = await _restClient.post(url: Apis.notification, request: notificationRequest.toJson());
      return Right(notificationResponseFromJson(response));
    }on ApiException catch (e) {
      return Left(ServerFailure(e.message,e.type));
    }
  }
}