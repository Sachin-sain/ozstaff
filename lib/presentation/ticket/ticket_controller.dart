import 'dart:async';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/attach_file_request.dart';
import 'package:ozstaff/datasource/remote/models/request/create_ticket_request.dart';
import 'package:ozstaff/datasource/remote/models/request/tickets_request.dart';
import 'package:ozstaff/datasource/remote/models/response/tickets_response.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/datasource/repository_Impl/tickets_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class TicketController extends GetxController {
  final _picker = ImagePicker();
  final subjectController = TextEditingController();
  final companyController = TextEditingController();
  final descriptionController = TextEditingController();
  final keywordController = TextEditingController();
  final listScrollController = ScrollController();
  List<Attach> attachFiles = [];
  List<String> attachments = [];
  var page = '1';
  final perPage = '50';
  final TicketsRepositoryImpl ticketRepositoryImpl = TicketsRepositoryImpl();
  List<Ticket> allTickets = [];
  File? image;
  bool isLoading = false;
  final restClient = Get.find<RestClient>();
  final part = MultiPart();

  putImage() async {
    isLoading = true;
    var data = await restClient.post(url: Apis.uploadFile, request: part.upload(image));
    data.fold((l) {
      if (l is ServerFailure) {
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([ControllerBuilders.createTicketController]);
      }
    }, (r) {
      update([ControllerBuilders.createTicketController]);
    });
    update([ControllerBuilders.createTicketController]);
  }

  void showCupertinoSheet(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return CupertinoActionSheet(
          actions: [
            GestureDetector(
              onTap: () {
                openImagePicker(context,ImageSource.camera);
              },
                child: Padding(
                  padding:  EdgeInsets.only(top: HeightDimensions.h_15,bottom: HeightDimensions.h_15,left: WidthDimensions.w_15),
                  child: OZTextWidget(title: 'Camera', style: AppTextStyle.normalTextStyle(FontSize.sp_14, AppColors.black)),
                )),
            GestureDetector(
              onTap: () {
                openImagePicker(context,ImageSource.gallery);
              },
                child: Padding(
                  padding:  EdgeInsets.only(top: HeightDimensions.h_15,bottom: HeightDimensions.h_15,left: WidthDimensions.w_15),
                  child: OZTextWidget(title: 'Gallery', style: AppTextStyle.normalTextStyle(FontSize.sp_14, AppColors.black)),
                )),
            GestureDetector(
              onTap: () {
                getVideo(context);
              },
                child: Padding(
                  padding:  EdgeInsets.only(top: HeightDimensions.h_15,bottom: HeightDimensions.h_15,left: WidthDimensions.w_15),
                  child: OZTextWidget(title: 'Video', style: AppTextStyle.normalTextStyle(FontSize.sp_14, AppColors.black)),
                )),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
            },
            child:  OZTextWidget(title: 'Cancel', style: AppTextStyle.normalTextStyle(FontSize.sp_14, AppColors.black)),
          ),
        );
      },
    );
  }

  Future<void> openImagePicker(BuildContext context,ImageSource source) async {
    final XFile? pickedImage = await _picker.pickImage(source: source);
    if (pickedImage != null) {
      image = File(pickedImage.path);
      String imagePath = pickedImage.name;
      List<String> parts = imagePath.split('image_picker_');
      if (parts.length >= 2) {
        String fileName = parts[1];
        attachFiles.add(Attach(name: fileName, size: '1.8mb'));
        putImage();
        update([ControllerBuilders.createTicketController]);
      }
      Navigator.pop(context);
    }
    update([ControllerBuilders.createTicketController]);
  }

  Future<void> getVideo(BuildContext context) async {
    final XFile? pickedImage = await _picker.pickVideo(source: ImageSource.gallery);
    if (pickedImage != null) {
      image = File(pickedImage.path);
      String imagePath = pickedImage.name;
      List<String> parts = imagePath.split('image_picker_');
      if (parts.length >= 2) {
        String fileName = parts[1];
        attachFiles.add(Attach(name: fileName, size: '1.8mb'));
        putImage();
        update([ControllerBuilders.createTicketController]);
      }
      Navigator.pop(context);
    }
    update([ControllerBuilders.createTicketController]);
  }

  onRemove(int index){
    attachFiles.removeAt(index);
    update([ControllerBuilders.createTicketController]);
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

class Attach {
  final String? size;
  final String? name;

  Attach({required this.size, required this.name,});

}