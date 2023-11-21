import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/presentation/face_punch/face_controller.dart';
import 'package:ozstaff/presentation/home/home_controller.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/utils/utility.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class AttendancePunch extends StatefulWidget {
  const AttendancePunch({super.key});

  @override
  State<AttendancePunch> createState() => _AttendancePunchState();
}

class _AttendancePunchState extends State<AttendancePunch> {
  DateTime date = DateTime.now();
  final FaceController faceController = Get.put(FaceController());
  final HomeController homeController = Get.put(HomeController());
  String address = '';
  GoogleMapController? mapController;

  late CameraPosition _kGooglePlex;

  @override
  void initState() {
    faceController.resetLoader();
    setupCurrentLocation();
    super.initState();
  }

  setupCurrentLocation() async {
    final latLong = faceController.getLocation();

    _kGooglePlex = CameraPosition(
      target: LatLng(latLong.latitude, latLong.longitude),
      zoom: 14.4746,
    );
    setState(() {
      _kGooglePlex = CameraPosition(
        target: LatLng(latLong.latitude, latLong.longitude),
        zoom: 10.4746,
      );
    });
    mapController?.animateCamera(CameraUpdate.newLatLngZoom(
        LatLng(latLong.latitude, latLong.longitude), 14.4746));

    address = await faceController.getAddressFromLatLng();
    await faceController.getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: faceController,
        id: ControllerBuilders.attendenceController,
        builder: (controller) {
          return OZScaffold(
              extendBody: false,
              safeArea: AppColors.white,
              bottomNavigationBar: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: WidthDimensions.w_15,
                    vertical: HeightDimensions.h_15),
                child: OzTextButton(
                    title: faceController.actionType == ShiftActionType.clockIn
                        ? "Clock In"
                        : "Clock Out",
                    margin: EdgeInsets.zero,
                    buttonColor: AppColors.appColor,
                    fontSize: FontSize.sp_16,
                    onTap: () async {
                      await faceController.uploadImage(context);
                    }),
              ),
              appBar: PreferredSize(
                  preferredSize: Size.fromHeight(HeightDimensions.h_50),
                  child: Stack(
                    children: [
                      const OzAppBar(
                          title: 'Attendance Punch', backButton: true),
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
              body: Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        VerticalSpacing(height: HeightDimensions.h_20),
                        if (faceController.capturedImage != null)
                          OzContainer(
                            decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                            ),
                            height: HeightDimensions.h_120,
                            width: HeightDimensions.h_120,
                            child: ClipRRect(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10)),
                              child: Image.file(
                                File(faceController.capturedImage!.path),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        VerticalSpacing(height: HeightDimensions.h_8),
                        OZTextWidget(
                            title: date.toDateString(DateFormats
                                .eeeDDyyyyhhmma), //Mon 25,2023 | 09:00 AM',
                            style: AppTextStyle.themeBoldNormalTextStyle(
                                fontSize: FontSize.sp_12)),
                        VerticalSpacing(height: HeightDimensions.h_35),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: WidthDimensions.w_20),
                            child: Container(
                              decoration: const BoxDecoration(
                                color: AppColors.borderColorLight,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(14),
                                    topRight: Radius.circular(14)),
                              ),
                              padding: EdgeInsets.all(WidthDimensions.w_10),
                              child: ClipRRect(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(14)),
                                child: GoogleMap(
                                  mapType: MapType.normal,
                                  myLocationEnabled: true,
                                  myLocationButtonEnabled: true,
                                  initialCameraPosition: _kGooglePlex,
                                  onMapCreated:
                                      (GoogleMapController controller) {
                                    mapController = controller;
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            color: AppColors.borderColorLight,
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(14),
                                bottomRight: Radius.circular(14)),
                          ),
                          margin: EdgeInsets.symmetric(
                              horizontal: WidthDimensions.w_20),
                          padding: EdgeInsets.only(
                              left: WidthDimensions.w_20,
                              right: WidthDimensions.w_20,
                              bottom: HeightDimensions.h_20,
                              top: HeightDimensions.h_5),
                          child: address.isEmpty
                              ? Container()
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                        height: HeightDimensions.h_15,
                                        width: HeightDimensions.h_15,
                                        child:
                                            Image.asset(Images.locationWhite)),
                                    SizedBox(
                                      width: WidthDimensions.w_7,
                                    ),
                                    Expanded(
                                      child: Text(
                                        address,
                                        style: AppTextStyle
                                            .themeNormaInterTextStyle(
                                          fontSize: FontSize.sp_12,
                                        ).copyWith(
                                            color: AppColors.blackButton),
                                        maxLines: 5,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                        VerticalSpacing(height: HeightDimensions.h_10),
                      ],
                    ),
                  ),
                  if (controller.isLoading)
                    const Center(
                      child: OZActivityIndicator(),
                    )
                ],
              ));
        });
  }
}
