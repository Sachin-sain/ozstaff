import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/attach_file_request.dart';
import 'package:ozstaff/datasource/remote/models/request/attachment_request.dart';
import 'package:ozstaff/datasource/remote/models/request/create_ticket_request.dart';
import 'package:ozstaff/datasource/remote/models/request/tickets_request.dart';
import 'package:ozstaff/datasource/remote/models/response/tickets_response.dart';
import 'package:ozstaff/datasource/remote/services/apis.dart';
import 'package:ozstaff/datasource/remote/services/dio/rest_client.dart';
import 'package:ozstaff/datasource/repository_Impl/tickets_repository_impl.dart';
import 'package:ozstaff/presentation/dashboard/dashboard.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:video_compress/video_compress.dart';

class TicketController extends GetxController {
  final _picker = ImagePicker();
  final subjectController = TextEditingController();
  final companyController = TextEditingController();
  final descriptionController = TextEditingController();
  final keywordController = TextEditingController();
  var listScrollController = ScrollController();
  List<AttachmentRequest> attachFiles = [];
  List<String> attachments = [];
  var page = '1';
  final perPage = '50';
  final TicketsRepositoryImpl ticketRepositoryImpl = TicketsRepositoryImpl();
  List<Ticket> allTickets = [];
  File? image;
  FilePickerResult? document;
  bool isLoading = false;
  final restClient = Get.find<RestClient>();
  final part = MultiPart();
  double sizeKbs = 0;
  final int maxSizeKbs = 5120;
  initScrollController() {
    listScrollController = ScrollController();
  }

  putImage() async {
    isLoading = true;
    var data = await restClient.post(
        url: Apis.uploadFile, request: part.upload(image));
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

  void pickFile(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(allowMultiple: false);
    if (result != null) {
      print("=========================yeh hai result $result");
      uploadDocument(context, result);
    }
    update([ControllerBuilders.createTicketController]);
  }

  uploadImage(BuildContext context, File file) async {
    final bytes = await file.length();
    if (bytes / (1024 * 1024) >= 5 && context.mounted) {
      CommonAlert.showAlert(
        context: context,
        message: 'Max allowed size is 5 MB',
      );
      return;
    }
    isLoading = true;
    update([ControllerBuilders.createTicketController]);

    var data = await ticketRepositoryImpl.uploadImage(file);
    data.fold((l) {
      if (l is ServerFailure) {
        CommonAlert.showAlert(
            context: context,
            message: l.message,
            forceAlert: l.type == ExceptionType.logout,
            onTap: () {
              if (l.type == ExceptionType.logout) {
                logoutUser();
              }
            });
        isLoading = false;
        update([ControllerBuilders.createTicketController]);
      }
    }, (r) async {
      isLoading = false;
      final fileData = r.data;
      attachFiles.add(AttachmentRequest(
          name: fileData?.fileName ?? '',
          size: bytes,
          url: fileData?.fileUrl ?? ''));

      update([ControllerBuilders.createTicketController]);
    });
    update([ControllerBuilders.createTicketController]);
  }

  uploadVideo(BuildContext context, File file) async {
    final bytes = await file.length();
    if (bytes / (1024 * 1024) >= 20 && context.mounted) {
      CommonAlert.showAlert(
        context: context,
        message: 'Max allowed size is 20 MBB',
      );
      return;
    }
    isLoading = true;
    update([ControllerBuilders.createTicketController]);

    var data = await ticketRepositoryImpl.uploadVideo(file);
    data.fold((l) {
      if (l is ServerFailure) {
        CommonAlert.showAlert(
            context: context,
            message: l.message,
            forceAlert: l.type == ExceptionType.logout,
            onTap: () {
              if (l.type == ExceptionType.logout) {
                logoutUser();
              }
            });
        isLoading = false;
        update([ControllerBuilders.createTicketController]);
      }
    }, (r) async {
      isLoading = false;
      final fileData = r.data;

      attachFiles.add(AttachmentRequest(
          name: fileData?.fileName ?? '',
          size: bytes,
          url: fileData?.fileUrl ?? ''));

      update([ControllerBuilders.createTicketController]);
    });
    update([ControllerBuilders.createTicketController]);
  }

  uploadDocument(BuildContext context, FilePickerResult file) async {
    final size = file.files.first.size;
    sizeKbs = size / 1024;
    if (sizeKbs > maxSizeKbs) {
      CommonAlert.showAlert(
        context: context,
        message: 'Max allowed size is 5 MB',
      );
      return;
    }
    isLoading = true;
    update([ControllerBuilders.createTicketController]);

    var data = await ticketRepositoryImpl.uploadDocument(file);
    data.fold((l) {
      if (l is ServerFailure) {
        CommonAlert.showAlert(
            context: context,
            message: l.message,
            forceAlert: l.type == ExceptionType.logout,
            onTap: () {
              if (l.type == ExceptionType.logout) {
                logoutUser();
              }
            });
        isLoading = false;
        update([ControllerBuilders.createTicketController]);
      }
    }, (r) async {
      isLoading = false;
      final fileData = r.data;
      attachFiles.add(AttachmentRequest(
          name: fileData?.fileName ?? '',
          size: size,
          url: fileData?.fileUrl ?? ''));

      update([ControllerBuilders.createTicketController]);
    });
    update([ControllerBuilders.createTicketController]);
  }

  Future<void> openImagePicker(BuildContext context, ImageSource source) async {
    final XFile? pickedImage =
        await _picker.pickImage(source: source, imageQuality: 20);
    if (pickedImage != null) {
      image = File(pickedImage.path);
      if (image != null) {
        uploadImage(context, image!);
      }
      //Get.back();
    }
    update([ControllerBuilders.createTicketController]);
  }

  String getFileSizeString({required int bytes, int decimals = 2}) {
    const suffixes = ["b", "kb", "mb", "gb", "tb"];
    if (bytes == 0) return '0${suffixes[0]}';
    var i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
  }

  Future<void> getVideo(BuildContext context) async {
    final XFile? pickedImage = await _picker.pickVideo(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      MediaInfo? mediaInfo = await VideoCompress.compressVideo(
        pickedImage.path,
        quality: VideoQuality.MediumQuality,
        deleteOrigin: false, // It's false by default
      );
      File video = File(mediaInfo?.path ?? pickedImage.path);

      uploadVideo(context, video);
      // String imagePath = pickedImage.name;
      // List<String> parts = imagePath.split('image_picker_');
      // if (parts.length >= 2) {
      //   String fileName = parts[1];
      //   // attachFiles.add(Attach(name: fileName, size: '1.8mb', url: ''));
      //   putImage();
      //   update([ControllerBuilders.createTicketController]);
      // }
      //Get.back();
    }
    update([ControllerBuilders.createTicketController]);
  }

  onRemove(int index) {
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
        CommonAlert.showAlert(
            context: context,
            message: l.message,
            forceAlert: l.type == ExceptionType.logout,
            onTap: () {
              if (l.type == ExceptionType.logout) {
                logoutUser();
              }
            });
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
      CommonAlert.showAlert(
        context: context,
        message: 'Please enter company name',
      );
      return false;
    } else if (subjectController.text.isEmpty) {
      CommonAlert.showAlert(
        context: context,
        message: 'Please enter subject',
      );
      return false;
    } else if (descriptionController.text.isEmpty) {
      CommonAlert.showAlert(
        context: context,
        message: 'Please enter description',
      );
      return false;
    }
    return true;
  }

  void clear() {
    subjectController.text = '';
    companyController.text = '';
    descriptionController.text = '';
    attachments = [];
    attachFiles = [];
    allTickets = [];
  }

//  Compress file and get file.
  Future<File> compressAndGetFile(File file, String targetPath) async {
    var result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 50,
    );
    File resultFile = File(result!.path);

    print(file.lengthSync());
    print(resultFile.lengthSync());

    return resultFile;
  }

  void createNewTickets(BuildContext context) async {
    if (!isFormValid(context)) {
      return;
    }
    isLoading = true;
    update([ControllerBuilders.createTicketController]);
    var data = await ticketRepositoryImpl.createTicket(CreateTicketsRequest(
      subject: subjectController.text,
      description: descriptionController.text,
      company: companyController.text,
      attachment: attachFiles.isEmpty ? null : attachFiles,
    ));
    isLoading = false;
    update([ControllerBuilders.createTicketController]);

    data.fold((l) {
      if (l is ServerFailure) {
        CommonAlert.showAlert(
            context: context,
            message: l.message,
            forceAlert: l.type == ExceptionType.logout,
            onTap: () {
              if (l.type == ExceptionType.logout) {
                logoutUser();
              }
            });
        update([ControllerBuilders.createTicketController]);
      }
    }, (r) {
      final message = r.message ?? '';
      if (message == 'Ticket created successfully') {
        getAllTickets(context);
        CommonAlert.showAlert(
            context: context,
            message: message,
            forceAlert: true,
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => DashBoard(index: 3)));
              clear();
            });
      } else {
        CommonAlert.showAlert(
            context: context,
            message: message,
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => DashBoard(index: 3)));
              clear();
            });
      }
      update([ControllerBuilders.createTicketController]);
    });
    update([ControllerBuilders.createTicketController]);
  }
}

class Attach {
  final String? size;
  final String? name;
  final String? url;

  Attach({
    required this.size,
    required this.name,
    required this.url,
  });
}
