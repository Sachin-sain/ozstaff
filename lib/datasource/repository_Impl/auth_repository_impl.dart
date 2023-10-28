import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/request/create_password_request.dart';
import 'package:ozstaff/datasource/remote/models/request/forgot_password.dart';
import 'package:ozstaff/datasource/remote/models/request/login_request.dart';
import 'package:ozstaff/datasource/remote/models/request/otp_request.dart';
import 'package:ozstaff/datasource/remote/models/request/phone_login_request.dart';
import 'package:ozstaff/datasource/remote/models/request/session_login_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';
import 'package:ozstaff/datasource/remote/models/response/login_response.dart';
import 'package:ozstaff/datasource/remote/models/response/otp_response.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final _restClient = Get.find<RestClient>();

  @override
  Future<Either<Failure, LoginResponse>> login(LoginRequest loginParams) async {
    try {
      final response = await _restClient.post(
          url: Apis.login, request: loginParams.toJson());
      return Right(loginResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message ?? '', e.type));
    }
  }

  @override
  Future<Either<Failure, CommonResponse>> phoneLogin(
      PhoneLoginRequest phoneParams) async {
    try {
      final response = await _restClient.post(
          url: Apis.phoneLogin, request: phoneParams.toJson());
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message ?? '', e.type));
    }
  }

  @override
  Future<Either<Failure, CommonResponse>> forgotPassword(
      ForgotPasswordRequest forgotPasswordRequest) async {
    try {
      final response = await _restClient.post(
          url: Apis.forgotPassword, request: forgotPasswordRequest.toJson());
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message ?? '', e.type));
    }
  }

  @override
  Future<Either<Failure, OtpResponse>> otp(OtpRequest request) async {
    try {
      final response =
          await _restClient.post(url: Apis.otp, request: request.toJson());
      return Right(otpResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message ?? '', e.type));
    }
  }

  @override
  Future<Either<Failure, CommonResponse>> createPassword(
      CreatePasswordRequest request) async {
    try {
      final response = await _restClient.post(
          url: Apis.createPassword,
          request: request.toJson(),
          params: {
            "id": int.parse(LocalStorage.getString(GetXStorageConstants.userId))
          });
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message ?? '', e.type));
    }
  }

  @override
  Future<Either<Failure, CommonResponse>> sessionLogin(
      SessionLoginRequest request) async {
    try {
      final response = await _restClient.post(
          url: Apis.sessionLogin,
          request: request.toJson(),
          params: {
            "id": int.parse(LocalStorage.getString(GetXStorageConstants.userId))
          });
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message ?? '', e.type));
    }
  }

  @override
  Future<Either<Failure, CommonResponse>> logout() async {
    try {
      final response = await _restClient.get(url: Apis.logout);
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }
}
