import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/create_ticket_request.dart';
import 'package:ozstaff/datasource/remote/models/request/tickets_request.dart';
import 'package:ozstaff/datasource/remote/models/response/tickets_response.dart';
import 'package:ozstaff/datasource/repository_Impl/tickets_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class TicketController extends GetxController {
  final _picker = ImagePicker();
  final subjectController = TextEditingController();
  final companyController = TextEditingController();
  final descriptionController = TextEditingController();
  final keywordController = TextEditingController();
  final listScrollController = ScrollController();

  List<String> attachments = [];
  var page = '1';
  final perPage = '50';
  final TicketsRepositoryImpl ticketRepositoryImpl = TicketsRepositoryImpl();
  List<Ticket> allTickets = [];
  File? image;
  bool isLoading = false;
  Future<void> openImagePicker() async {
    final XFile? pickedImage =
        await _picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      image = File(pickedImage.path);
      update([ControllerBuilders.ticketController]);
    }
  }

  void scrollToLatestTicket() {
    if (listScrollController.hasClients) {
      final position = listScrollController.position.minScrollExtent;
      listScrollController.jumpTo(position);
    }
  }

  void getAllTickets(BuildContext context) async {
    isLoading = true;
    var data = await ticketRepositoryImpl.getTickets(TicketsRequest(
        keyword: keywordController.text, page: page, perPage: perPage));
    isLoading = false;
    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([ControllerBuilders.ticketController]);
      }
    }, (r) {
      allTickets = r.data.cast<Ticket>();
      scrollToLatestTicket();
      update([ControllerBuilders.ticketController]);
    });
    update([ControllerBuilders.ticketController]);
  }

  bool isFormValid(BuildContext context) {
    if (companyController.text.isEmpty) {
      ToastUtils.showCustomToast(context, 'Please enter company name', false);
      return false;
    } else if (subjectController.text.isEmpty) {
      ToastUtils.showCustomToast(context, 'Please enter subject', false);
      return false;
    } else if (descriptionController.text.isEmpty) {
      ToastUtils.showCustomToast(context, 'Please enter description', false);
      return false;
    }
    return true;
  }

  void clearFormData() {
    subjectController.text = '';
    companyController.text = '';
    descriptionController.text = '';
    attachments = [];
  }

  void createNewTickets(BuildContext context) async {
    if (!isFormValid(context)) {
      return;
    }
    isLoading = true;
    update([ControllerBuilders.ticketController]);
    var data = await ticketRepositoryImpl.createTicket(CreateTicketsRequest(
        subject: subjectController.text,
        description: descriptionController.text,
        company: companyController.text,
        attachment: attachments));
    isLoading = false;
    update([ControllerBuilders.createTicketController]);

    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([ControllerBuilders.createTicketController]);
      }
    }, (r) {
      final message = r.message ?? '';
      if (message == 'Ticket created successfully') {
        getAllTickets(context);
        ToastUtils.showCustomToast(context, message, true);
        clearFormData();
        Timer(const Duration(seconds: 1), () {
          Get.back();
        });
      } else {
        ToastUtils.showCustomToast(context, message, false);
      }
      update([ControllerBuilders.createTicketController]);
    });
    update([ControllerBuilders.createTicketController]);
  }
}
