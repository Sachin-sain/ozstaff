import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/face_punch/face_controller.dart';
import 'package:ozstaff/presentation/home/home_controller.dart';
import 'package:ozstaff/utils/utility.dart';
import 'package:ozstaff/widgets/camera_placeholder.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:ozstaff/widgets/spacing.dart';
import 'package:camera/camera.dart';
import 'package:ozstaff/utils/extensions.dart';

class FacePunch extends StatefulWidget {
  const FacePunch({super.key});

  @override
  State<FacePunch> createState() => _FacePunchState();
}

class _FacePunchState extends State<FacePunch> {
  CameraController? _cameraController;
  final HomeController homeController = Get.put(HomeController());
  final FaceController faceController = Get.put(FaceController());

  @override
  void initState() {
    initSetup();
    faceController.updateShift(
        homeController.actionType == ShiftActionType.clockIn
            ? homeController.upcomingShift!
            : homeController.ongoingShift!);
    faceController.updateShiftAction(homeController.actionType);
    super.initState();
  }

  Future<void> initSetup() async {
    if (faceController.cameraController != null) {
      _cameraController = faceController.cameraController!;
    }
    // faceController.upcomingShift = homeController.upcomingShift!;
    // final cameras = await availableCameras();
    // initCamera(cameras[1]);
  }

  Future initCamera(CameraDescription cameraDescription) async {
// create a CameraController
    _cameraController =
        CameraController(cameraDescription, ResolutionPreset.high);
// Next, initialize the controller. This returns a Future.
    try {
      await _cameraController!.initialize().then((_) {
        if (!mounted) return;
        setState(() {});
      });
    } on CameraException catch (e) {
      debugPrint("camera error $e");
    }
  }

  @override
  void dispose() {
    // Dispose of the controller when the widget is disposed.
    _cameraController!.dispose();
    super.dispose();
  }

  Future takePicture() async {
    if (!_cameraController!.value.isInitialized) {
      return null;
    }
    if (_cameraController!.value.isTakingPicture) {
      return null;
    }
    try {
      await _cameraController!.setFlashMode(FlashMode.off);
      XFile picture = await _cameraController!.takePicture();
      faceController.capturedImage = picture;
      Get.toNamed(AppRoutes.attendancePunch);

      // ));
    } on CameraException catch (e) {
      debugPrint('Error occured while taking picture: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final FaceController faceController = Get.find<FaceController>();
    return GetBuilder(
      init: faceController,
      id: ControllerBuilders.faceController,
      builder: (controller) {
        return OZScaffold(
          safeArea: AppColors.white,
          bottomNavigationBar: Container(
            color: AppColors.white,
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: WidthDimensions.w_15,
                  vertical: HeightDimensions.h_15),
              child: OzTextButton(
                  title: "Capture Image",
                  margin: EdgeInsets.zero,
                  buttonColor: AppColors.appColor,
                  fontSize: FontSize.sp_16,
                  onTap: () {
                    if (_cameraController == null) {
                      CommonAlert.showAlert(
                        context: context,
                        message: 'Something went wrong with the camera',
                      );
                      return;
                    }
                    takePicture();
                    //controller.openFrontImagePicker();
                  }),
            ),
          ),
          appBar: PreferredSize(
              preferredSize: Size.fromHeight(HeightDimensions.h_50),
              child: Stack(
                children: [
                  const OzAppBar(title: 'Face Punch', backButton: true),
                  Positioned(
                      top: HeightDimensions.h_13,
                      left: WidthDimensions.w_10,
                      child: GestureDetector(
                        onTap: () => Get.back(),
                        child: SizedBox(
                            height: HeightDimensions.h_28,
                            width: HeightDimensions.h_28,
                            child: Image.asset(Images.backIcon)),
                      )),
                ],
              )),
          body: Padding(
            padding: EdgeInsets.only(
                left: WidthDimensions.w_20, right: WidthDimensions.w_20),
            child: Column(
              children: [
                VerticalSpacing(height: HeightDimensions.h_10),
                OzContainer(
                  padding: EdgeInsets.only(
                      top: HeightDimensions.h_5,
                      bottom: HeightDimensions.h_10,
                      left: WidthDimensions.w_15,
                      right: WidthDimensions.w_15),
                  margin: EdgeInsets.only(top: HeightDimensions.h_15),
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: AppColors.lightGrey.withOpacity(0.6),
                      border: Border.all(
                        color: AppColors.borderColor,
                      ),
                      borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OZTextWidget(
                          title: faceController
                                  .getShift()
                                  .shiftStart
                                  ?.toDateString(DateFormats.eDDMMM) ??
                              '',
                          style: AppTextStyle.themeBoldNormalTextStyle(
                            fontSize: FontSize.sp_24,
                          )),
                      VerticalSpacing(height: HeightDimensions.h_10),
                      Row(
                        children: [
                          SizedBox(
                              height: HeightDimensions.h_15,
                              width: HeightDimensions.h_15,
                              child: Image.asset(Images.watch)),
                          HorizontalSpacing(width: WidthDimensions.w_5),
                          OZTextWidget(
                              title: homeController
                                  .getWorkTime(faceController.getShift()),
                              style: AppTextStyle.normalTextStyle(
                                  FontSize.sp_12, AppColors.black)),
                          HorizontalSpacing(width: WidthDimensions.w_10),
                          OzContainer(
                            height: HeightDimensions.h_10,
                            width: 1,
                            decoration: BoxDecoration(
                              color: AppColors.black.withOpacity(0.3),
                            ),
                          ),
                          HorizontalSpacing(width: WidthDimensions.w_10),
                          SizedBox(
                              height: HeightDimensions.h_15,
                              width: HeightDimensions.h_15,
                              child: Image.asset(Images.location)),
                          HorizontalSpacing(width: WidthDimensions.w_5),
                          OZTextWidget(
                            title: faceController.getShift().siteCity ?? '',
                            style: AppTextStyle.normalTextStyle(
                                FontSize.sp_12, AppColors.black),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      if (_cameraController != null)
                        Container(
                          height: double.infinity,
                          color: Colors.red,
                          child: AspectRatio(
                            aspectRatio: _cameraController!.value.aspectRatio,
                            child: CameraPreview(_cameraController!),
                          ),
                        ),
                      Container(
                        color: AppColors.scaffold,
                        height: HeightDimensions.h_15,
                      ),
                      const CameraPlaceholder(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
