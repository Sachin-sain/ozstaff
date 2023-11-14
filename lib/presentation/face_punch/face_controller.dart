import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/attendence_request.dart';
import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';
import 'package:ozstaff/datasource/repository_Impl/attendence_repository_impl.dart';
import 'package:ozstaff/datasource/repository_Impl/tickets_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/utils/utility.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class FaceController extends GetxController {
  final AttendenceRepositoryImpl attendenceRepositoryImpl =
      AttendenceRepositoryImpl();
  final TicketsRepositoryImpl ticketRepositoryImpl = TicketsRepositoryImpl();
  CameraController? cameraController;
  bool isLoading = false;
  WeeklyShift? upcomingShift;
  XFile? capturedImage;
  ShiftActionType actionType = ShiftActionType.clockIn;

  final _picker = ImagePicker();

  Future<void> openFrontImagePicker() async {
    final XFile? pickedImage = await _picker.pickImage(
        source: ImageSource.camera, preferredCameraDevice: CameraDevice.front);
    if (pickedImage != null) {
      final frontImage = File(pickedImage.path);
      update([ControllerBuilders.faceController]);
    }
  }

  Future<bool> cameraSetup(BuildContext context) async {
    final cameras = await availableCameras();
    return await initCamera(context, cameras[1]);
  }

  resetLoader() {
    isLoading = false;
  }

  Future<bool> initCamera(
      BuildContext context, CameraDescription cameraDescription) async {
// create a CameraController
    cameraController = CameraController(
        cameraDescription, ResolutionPreset.high,
        enableAudio: false);
    try {
      await cameraController!.initialize().then((_) {
        return Future.value(true);
      });
      return Future.value(true);
    } on CameraException catch (e) {
      debugPrint("camera error $e");
      if (context.mounted) {
        ToastUtils.showCustomToast(context, e.description ?? '', false);
      }

      return Future.value(false);
    }
  }

  updateShift(WeeklyShift shift) {
    upcomingShift = shift;
  }

  updateShiftAction(ShiftActionType to) {
    actionType = to;
  }

  uploadImage(BuildContext context) async {
    if (capturedImage == null) {
      ToastUtils.showCustomToast(context, 'Please capture your image', false);
      return;
    }
    File file = File(capturedImage!.path);
    final bytes = await file.length();
    if (bytes / (1024 * 1024) >= 5 && context.mounted) {
      ToastUtils.showCustomToast(context, 'Max allowed size is 5 MB', false);
      return;
    }
    isLoading = true;
    update([
      ControllerBuilders.faceController,
      ControllerBuilders.attendenceController
    ]);
    var data = await ticketRepositoryImpl.uploadImage(file);
    isLoading = false;

    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);

        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([
          ControllerBuilders.faceController,
          ControllerBuilders.attendenceController
        ]);
      }
    }, (r) async {
      // Get.offAndToNamed(AppRoutes.dashBoard);

      postAttendence(context, upcomingShift!, r.data?.fileName ?? '');
      update([
        ControllerBuilders.faceController,
        ControllerBuilders.attendenceController
      ]);
    });
    update([
      ControllerBuilders.faceController,
      ControllerBuilders.attendenceController
    ]);
  }

  postAttendence(BuildContext context, WeeklyShift shift, String photo) async {
    isLoading = true;
    update([
      ControllerBuilders.faceController,
      ControllerBuilders.attendenceController
    ]);
    var data = await attendenceRepositoryImpl.postAttendence(AttendenceRequest(
      jobseekarShiftId: '${shift.id ?? 0}',
      shiftStatus:
          actionType == ShiftActionType.clockIn ? 'checkin' : 'checkout',
      latitude: shift.siteLatitude ?? '',
      longitude: shift.siteLongitude ?? '',
      photo: photo,
    ));
    isLoading = false;
    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([
          ControllerBuilders.faceController,
          ControllerBuilders.attendenceController
        ]);
      }
    }, (r) {
      if (actionType == ShiftActionType.clockIn) {
        Get.offAndToNamed(AppRoutes.dashBoard);
      }
      update([
        ControllerBuilders.faceController,
        ControllerBuilders.attendenceController
      ]);
    });
    update([
      ControllerBuilders.faceController,
      ControllerBuilders.attendenceController
    ]);
  }
}
