import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/create_password_request.dart';
import 'package:ozstaff/datasource/remote/models/request/forgot_password.dart';
import 'package:ozstaff/datasource/remote/models/request/login_request.dart';
import 'package:ozstaff/datasource/remote/models/request/otp_request.dart';
import 'package:ozstaff/datasource/remote/models/request/phone_login_request.dart';
import 'package:ozstaff/datasource/remote/models/request/session_login_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';
import 'package:ozstaff/datasource/remote/models/response/login_response.dart';
import 'package:ozstaff/datasource/remote/models/response/otp_response.dart';

abstract class AuthRepository {
  Future<Either<Failure, LoginResponse>> login(LoginRequest loginParams);
  Future<Either<Failure, CommonResponse>> phoneLogin(PhoneLoginRequest phoneParams);
  Future<Either<Failure, CommonResponse>> forgotPassword(ForgotPasswordRequest forgotPasswordRequest);
  Future<Either<Failure, OtpResponse>> otp(OtpRequest request);
  Future<Either<Failure, CommonResponse>> createPassword(CreatePasswordRequest request);
  Future<Either<Failure, CommonResponse>> sessionLogin(SessionLoginRequest request);
  Future<Either<Failure, CommonResponse>> logout();
}