import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/request/attendence_request.dart';
import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';
import 'package:ozstaff/datasource/repository_Impl/attendence_repository_impl.dart';
import 'package:ozstaff/datasource/repository_Impl/tickets_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/utils/utility.dart';
import 'package:ozstaff/widgets/Oz_staff_dailog.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class FaceController extends GetxController {
  final AttendenceRepositoryImpl attendenceRepositoryImpl =
      AttendenceRepositoryImpl();
  final TicketsRepositoryImpl ticketRepositoryImpl = TicketsRepositoryImpl();
  CameraController? cameraController;
  bool isLoading = false;
  WeeklyShift? currentShift;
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

  Future<void> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    LocalStorage.setLatitude(position.latitude.toString());
    LocalStorage.setLongitude(position.longitude.toString());
  }

  LatLng getLocation() {
    final lat = LocalStorage.getLatitude() ?? '-33.865143';
    final longi = LocalStorage.getLongitute() ?? '151.209900';
    final latitude = double.parse(lat);
    final longitude = double.parse(longi);
    return LatLng(latitude, longitude);
  }

  // Future<String> getAddress() async {
  //   final latLong = getLocation();
  //   final coordinates = Coordinates(latLong.latitude, latLong.longitude);
  //   var addresses =
  //       await Geocoder.local.findAddressesFromCoordinates(coordinates);
  //   var first = addresses.first;
  //   final address =
  //       '${first.locality}, ${first.adminArea},${first.subLocality}, ${first.subAdminArea},${first.addressLine}, ${first.featureName},${first.thoroughfare}, ${first.subThoroughfare}';
  //   print(
  //       '${first.locality}, ${first.adminArea},${first.subLocality}, ${first.subAdminArea},${first.addressLine}, ${first.featureName},${first.thoroughfare}, ${first.subThoroughfare}');
  //   return address;
  // }

  Future<String> getAddressFromLatLng() async {
    final latLong = getLocation();

    await placemarkFromCoordinates(latLong.latitude, latLong.longitude)
        .then((List<Placemark> placemarks) {
      Placemark place = placemarks[0];
      final currentAddress =
          '${place.street}, ${place.subLocality},${place.subAdministrativeArea}, ${place.postalCode}';
      return currentAddress;
    }).catchError((e) {
      debugPrint(e);
      return '';
    });
    return '';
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
        CommonAlert.showAlert(
          context: context,
          message: e.description ?? '',
        );
      }

      return Future.value(false);
    }
  }

  updateShift(WeeklyShift shift) {
    currentShift = shift;
  }

  updateShiftAction(ShiftActionType to) {
    actionType = to;
  }

  uploadImage(BuildContext context) async {
    if (capturedImage == null) {
      CommonAlert.showAlert(
        context: context,
        message: 'Please capture your image',
      );
      return;
    }
    File file = File(capturedImage!.path);
    final bytes = await file.length();
    if (bytes / (1024 * 1024) >= 5 && context.mounted) {
      CommonAlert.showAlert(
        context: context,
        message: 'Max allowed size is 5 MB',
      );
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
        CommonAlert.showAlert(
            context: context,
            message: l.message,
            forceAlert: l.type == ExceptionType.logout,
            onTap: () {
              if (l.type == ExceptionType.logout) {
                logoutUser();
              }
            });
        update([
          ControllerBuilders.faceController,
          ControllerBuilders.attendenceController
        ]);
      }
    }, (r) async {
      // Get.offAndToNamed(AppRoutes.dashBoard);

      postAttendence(context, currentShift!, r.data?.fileName ?? '');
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

  WeeklyShift getShift() {
    return currentShift!;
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
      latitude: LocalStorage.getLatitude(),
      longitude: LocalStorage.getLatitude(),
      photo: photo,
    ));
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
        update([
          ControllerBuilders.faceController,
          ControllerBuilders.attendenceController
        ]);
      }
    }, (r) {
      showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context2) {
            return OzStaffDialog(
                title: actionType == ShiftActionType.clockIn
                    ? 'You have successfully Clocked-in'
                    : 'You have successfully Clocked-out',
                buttonTitle: 'Okay',
                onTap: () async {
                  Get.offAndToNamed(AppRoutes.dashBoard);
                });
          });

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
