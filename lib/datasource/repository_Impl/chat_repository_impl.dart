import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/chat_reply_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/domain/repository/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final _restClient = Get.find<RestClient>();

  @override
  Future<Either<Failure, CommonResponse>> replyMessageChat(
      ChatReplyRequest chatReplyRequest) async {
    try {
      final response = await _restClient.post(
          url: Apis.replyChat, request: chatReplyRequest.toJson());
      return Right(commonResponseFromJson(response));
    } on ApiException catch (e) {
      return Left(ServerFailure(e.message, e.type));
    }
  }
}
