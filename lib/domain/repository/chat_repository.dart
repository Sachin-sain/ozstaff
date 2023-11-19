import 'package:dartz/dartz.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/chat_reply_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';

abstract class ChatRepository {
  Future<Either<Failure, CommonResponse>> replyMessageChat(
      ChatReplyRequest chatReplyRequest);
}
