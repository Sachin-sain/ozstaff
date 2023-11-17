import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/create_ticket_request.dart';
import 'package:ozstaff/datasource/remote/models/request/tickets_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';
import 'package:ozstaff/datasource/remote/models/response/file_upload_response.dart';
import 'package:ozstaff/datasource/remote/models/response/tickets_response.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/domain/repository/tickets_repository.dart';

class TicketsRepositoryImpl implements TicketsRepository {
  final _restClient = Get.find<RestClient>();
  @override
  Future<Either<Failure, TicketsResponse>> getTickets(
      TicketsRequest request) async {
    try {
      final response =
          await _restClient.post(url: Apis.tickets, request: request.toJson());
      return Right(ticketResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }

  @override
  Future<Either<Failure, CommonResponse>> createTicket(
      CreateTicketsRequest request) async {
    try {
      final response = await _restClient.post(
          url: Apis.createTicket, request: request.toJson());
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    } on Exception catch (e) {
      return Left(
        ServerFailure(
          'Something went wrong, try again later',
          ExceptionType.custom,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, FileUploadResponse>> uploadImage(File file) async {
    try {
      final response =
          await _restClient.uploadImage(url: Apis.uploadFile, file: file);
      return Right(fileUploadResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }

  @override
  Future<Either<Failure, FileUploadResponse>> uploadVideo(File file) async {
    try {
      final response =
          await _restClient.uploadImage(url: Apis.uploadFile, file: file);
      return Right(fileUploadResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }

  @override
  Future<Either<Failure, FileUploadResponse>> uploadDocument(FilePickerResult file) async {
    try {
      final response =
          await _restClient.uploadDocument(url: Apis.uploadFile, file: file);
      return Right(fileUploadResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }
}
