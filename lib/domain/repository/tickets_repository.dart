import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:file_picker/file_picker.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/create_ticket_request.dart';
import 'package:ozstaff/datasource/remote/models/request/tickets_request.dart';
import 'package:ozstaff/datasource/remote/models/response/commonResponse.dart';
import 'package:ozstaff/datasource/remote/models/response/file_upload_response.dart';
import 'package:ozstaff/datasource/remote/models/response/tickets_response.dart';

abstract class TicketsRepository {
  Future<Either<Failure, TicketsResponse>> getTickets(TicketsRequest request);
  Future<Either<Failure, CommonResponse>> createTicket(
      CreateTicketsRequest request);
  Future<Either<Failure, FileUploadResponse>> uploadImage(File file);
  Future<Either<Failure, FileUploadResponse>> uploadVideo(File file);
  Future<Either<Failure, FileUploadResponse>> uploadDocument(FilePickerResult file);
}
