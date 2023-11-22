import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/presentation/dashboard/dashboard.dart';
import 'package:ozstaff/presentation/face_punch/face_controller.dart';
import 'package:ozstaff/presentation/home/home_controller.dart';
import 'package:ozstaff/utils/utility.dart';
import 'package:ozstaff/widgets/Oz_staff_dailog.dart';
import 'package:ozstaff/widgets/calender_view.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_switch.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:ozstaff/widgets/spacing.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:permission_handler/permission_handler.dart';
import '../../datasource/remote/models/response/otp_response.dart';

class HomePage extends StatefulWidget {
  final List<AvailabilityReason>? reason;
  const HomePage({super.key, this.reason});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController homeController = Get.put(HomeController());
  final SwitchController switchController = Get.put(SwitchController());
  final FaceController faceController = Get.put(FaceController());

  final tempFlag = false;

  @override
  void initState() {
    homeController.getCurrentLocation();
    homeController.requestSimilarJobs(context);
    homeController.fetchDashboard(context);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OZScaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(HeightDimensions.h_80),
        child: Padding(
          padding: EdgeInsets.only(
              top: HeightDimensions.h_20,
              bottom: HeightDimensions.h_8,
              left: WidthDimensions.w_20,
              right: WidthDimensions.w_20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.profile),
                    child: OzContainer(
                      height: HeightDimensions.h_50,
                      width: HeightDimensions.h_50,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              image: NetworkImage(LocalStorage.getString(
                                  GetXStorageConstants.profilePic)))),
                    ),
                  ),
                  HorizontalSpacing(width: WidthDimensions.w_15),
                  GetBuilder(
                    init: homeController,
                    id: ControllerBuilders.homeController,
                    builder: (controller) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          OZTextWidget(
                              title: controller.greeting(),
                              style: AppTextStyle.normalTextStyle(
                                  FontSize.sp_12, AppColors.black)),
                          OZTextWidget(
                              title: LocalStorage.getString(
                                  GetXStorageConstants.userName),
                              style: AppTextStyle.themeBoldSevenTextStyle(
                                  fontSize: FontSize.sp_20,
                                  color: AppColors.black)),
                        ],
                      );
                    },
                  )
                ],
              ),
              GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.notification),
                child: SizedBox(
                  height: HeightDimensions.h_16,
                  width: HeightDimensions.h_16,
                  child: Image.asset(Images.notification),
                ),
              )
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                  left: WidthDimensions.w_20, right: WidthDimensions.w_20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  VerticalSpacing(height: HeightDimensions.h_20),
                  OzContainer(
                    padding: EdgeInsets.only(
                        left: WidthDimensions.w_15,
                        right: WidthDimensions.w_15,
                        top: HeightDimensions.h_15,
                        bottom: HeightDimensions.h_15),
                    decoration: BoxDecoration(
                        color: AppColors.blackButton,
                        borderRadius: BorderRadius.circular(15)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OZTextWidget(
                            title: 'Availability',
                            style: AppTextStyle.themeBoldNormalTextStyle(
                                fontSize: FontSize.sp_16,
                                color: AppColors.white)),
                        GetBuilder(
                          id: ControllerBuilders.switchController,
                          init: switchController,
                          builder: (controller) {
                            return SizedBox(
                                height: HeightDimensions.h_30,
                                child: OzStaffSwitch(
                                    key: UniqueKey(),
                                    value: controller.changeStatus,
                                    onChanged: (v) {
                                      controller.updateAvailability(v);
                                      if (v == false) {
                                        showDialog(
                                          barrierDismissible: false,
                                          context: context,
                                          builder: (BuildContext context) {
                                            return OzStaffCheckDialog(
                                              value: v,
                                              reason: LocalStorage.getList(
                                                  GetXStorageConstants
                                                      .reasonList),
                                              onClose: () {
                                                controller
                                                    .updateAvailability(true);
                                              },
                                              onSubmit: (reason) async {
                                                await switchController
                                                    .changeAvailability(
                                                        context, "2", reason);
                                              },
                                            );
                                          },
                                        );
                                      } else {
                                        controller.changeAvailability(
                                            context, '1', 'available');
                                      }
                                    }));
                          },
                        )
                      ],
                    ),
                  ),
                  GetBuilder(
                    id: ControllerBuilders.homeController,
                    init: homeController,
                    builder: (getController) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (getController.shifts.isNotEmpty)
                            OzContainer(
                              margin: EdgeInsets.only(
                                top: HeightDimensions.h_15,
                              ),
                              padding: EdgeInsets.only(
                                  left: WidthDimensions.w_15,
                                  right: WidthDimensions.w_15,
                                  top: HeightDimensions.h_15,
                                  bottom: HeightDimensions.h_15),
                              decoration: BoxDecoration(
                                  color: AppColors.appColor.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(15),
                                  border:
                                      Border.all(color: AppColors.appColor)),
                              child: Row(
                                children: [
                                  SizedBox(
                                      width: WidthDimensions.w_100,
                                      child: Image.asset(Images.clock)),
                                  HorizontalSpacing(
                                      width: WidthDimensions.w_20),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      OZTextWidget(
                                          title:
                                              'You have shift allocated\nplease view the details\nto accept it.',
                                          style: AppTextStyle
                                              .themeBoldNormalTextStyle(
                                                  fontSize: FontSize.sp_13,
                                                  color: AppColors.black)),
                                      GestureDetector(
                                        onTap: () {
                                          Get.toNamed(AppRoutes.shiftDetail,
                                              arguments: {
                                                'shift':
                                                    getController.shifts.first,
                                                'inDays': true
                                              });
                                        },
                                        child: OzContainer(
                                          margin: EdgeInsets.only(
                                              top: HeightDimensions.h_10),
                                          padding: EdgeInsets.only(
                                              top: HeightDimensions.h_6,
                                              bottom: HeightDimensions.h_6,
                                              left: WidthDimensions.w_20,
                                              right: WidthDimensions.w_20),
                                          decoration: BoxDecoration(
                                              color: AppColors.appColor,
                                              borderRadius:
                                                  BorderRadius.circular(20)),
                                          child: OZTextWidget(
                                              title: 'View',
                                              style: AppTextStyle
                                                  .themeBoldNormalTextStyle(
                                                      fontSize: FontSize.sp_13,
                                                      color: AppColors.white)),
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          if (getController.ongoingShift != null)
                            VerticalSpacing(height: HeightDimensions.h_20),
                          if (getController.ongoingShift != null)
                            OZTextWidget(
                                title: 'Ongoing Shift',
                                style: AppTextStyle.themeBoldSixTextStyle(
                                    fontSize: FontSize.sp_14)),
                          if (getController.ongoingShift != null)
                            OzContainer(
                              padding: EdgeInsets.only(
                                  top: HeightDimensions.h_15,
                                  bottom: HeightDimensions.h_15,
                                  left: WidthDimensions.w_15,
                                  right: WidthDimensions.w_15),
                              margin:
                                  EdgeInsets.only(top: HeightDimensions.h_8),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: AppColors.appColor.withOpacity(0.1),
                                  border: Border.all(
                                      color: AppColors.appColor, width: 0.3),
                                  borderRadius: BorderRadius.circular(20)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          OZTextWidget(
                                              title: getController
                                                      .ongoingShift?.shiftStart
                                                      ?.toDateString(
                                                          DateFormats.eDDMMM) ??
                                                  '',
                                              style: AppTextStyle
                                                  .themeBoldSixTextStyle(
                                                fontSize: FontSize.sp_20,
                                              )),
                                          HorizontalSpacing(
                                              width: WidthDimensions.w_15),
                                          OzContainer(
                                            margin: EdgeInsets.only(
                                                top: HeightDimensions.h_5),
                                            padding: EdgeInsets.only(
                                                left: WidthDimensions.w_8,
                                                right: WidthDimensions.w_8,
                                                top: HeightDimensions.h_2,
                                                bottom: HeightDimensions.h_2),
                                            decoration: BoxDecoration(
                                              color: AppColors.appColor,
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: Center(
                                              child: OZTextWidget(
                                                  title:
                                                      '${(getController.ongoingShift?.workDuration ?? 0).getHoursFromMins()}',
                                                  style: AppTextStyle
                                                      .normalTextStyle(
                                                          FontSize.sp_13,
                                                          AppColors.white)),
                                            ),
                                          )
                                        ],
                                      ),
                                      // const Icon(Icons.more_horiz),
                                    ],
                                  ),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  Row(
                                    children: [
                                      SizedBox(
                                          height: HeightDimensions.h_15,
                                          width: HeightDimensions.h_15,
                                          child: Image.asset(Images.watch)),
                                      HorizontalSpacing(
                                          width: WidthDimensions.w_5),
                                      OZTextWidget(
                                          title: getController.getWorkTime(
                                              getController.ongoingShift!),
                                          style: AppTextStyle.normalTextStyle(
                                              FontSize.sp_12, AppColors.black)),
                                      HorizontalSpacing(
                                          width: WidthDimensions.w_10),
                                      OzContainer(
                                        height: HeightDimensions.h_10,
                                        width: 1,
                                        decoration: BoxDecoration(
                                            color: AppColors.black
                                                .withOpacity(0.3)),
                                      ),
                                      HorizontalSpacing(
                                          width: WidthDimensions.w_10),
                                      SizedBox(
                                          height: HeightDimensions.h_15,
                                          width: HeightDimensions.h_15,
                                          child: Image.asset(Images.location)),
                                      HorizontalSpacing(
                                          width: WidthDimensions.w_5),
                                      OZTextWidget(
                                          title: getController
                                                  .ongoingShift?.siteCity ??
                                              '',
                                          style: AppTextStyle.normalTextStyle(
                                              FontSize.sp_12, AppColors.black)),
                                    ],
                                  ),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_18),
                                  SizedBox(
                                    height: HeightDimensions.h_15,
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                      child: LinearProgressIndicator(
                                        value: getController.getOngoingProgress(
                                            getController.ongoingShift!),
                                        valueColor:
                                            const AlwaysStoppedAnimation<Color>(
                                                AppColors.appColor),
                                        backgroundColor: AppColors.white,
                                      ),
                                    ),
                                  ),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  GestureDetector(
                                    onTap: () {
                                      showDialog(
                                          context: context,
                                          builder: (context2) {
                                            return OzStaffDialogWithRichText(
                                              title:
                                                  "You are going to check out for today's shift",
                                              richText: RichText(
                                                text: TextSpan(
                                                  text: 'Today’s working hours',
                                                  style: AppTextStyle
                                                      .themeNormalLightTextStyle(
                                                          fontSize:
                                                              FontSize.sp_11,
                                                          color: AppColors
                                                              .blackLight),
                                                  children: <TextSpan>[
                                                    TextSpan(
                                                        text:
                                                            ' ${getController.getHourOngoingWorkedDuration()}',
                                                        style: AppTextStyle
                                                            .themeNormalLightTextStyle(
                                                                fontSize:
                                                                    FontSize
                                                                        .sp_11,
                                                                color: AppColors
                                                                    .appColor)),
                                                  ],
                                                ),
                                              ),
                                              buttonTitle: 'Okay',
                                              onTap: () async {
                                                getController.actionType =
                                                    ShiftActionType.clockOut;
                                                final cameraPermissionStatus =
                                                    await Permission.camera
                                                        .request();
                                                final locaionEnabled =
                                                    await Permission
                                                        .locationWhenInUse
                                                        .serviceStatus
                                                        .isEnabled;
                                                final locationPermissionStatus =
                                                    await Permission.location
                                                        .request();
                                                if (cameraPermissionStatus ==
                                                        PermissionStatus
                                                            .denied ||
                                                    cameraPermissionStatus ==
                                                        PermissionStatus
                                                            .permanentlyDenied) {
                                                  if (context.mounted) {
                                                    showDialog(
                                                        context: context,
                                                        builder: (context) {
                                                          return OzStaffDialog(
                                                            title:
                                                                "Enable camera access to Clock-out",
                                                            buttonTitle: 'Okay',
                                                            onTap: () {},
                                                          );
                                                        });
                                                  }
                                                } else if (locationPermissionStatus ==
                                                        PermissionStatus
                                                            .denied ||
                                                    cameraPermissionStatus ==
                                                        PermissionStatus
                                                            .permanentlyDenied ||
                                                    !locaionEnabled) {
                                                  if (context.mounted) {
                                                    showDialog(
                                                        context: context,
                                                        builder: (context) {
                                                          return OzStaffDialog(
                                                            title:
                                                                "Enable Location access to Clock-out",
                                                            buttonTitle: 'Okay',
                                                            onTap: () {},
                                                          );
                                                        });
                                                  }
                                                } else {
                                                  // if (permissionStatus) {
                                                  await faceController
                                                      .cameraSetup(context);
                                                  Timer(
                                                      const Duration(
                                                          seconds: 1), () {
                                                    Get.toNamed(
                                                      AppRoutes.facePunch,
                                                    )?.then((value) =>
                                                        homeController
                                                            .fetchDashboard(
                                                                context));
                                                  });
                                                }
                                              },
                                            );
                                          });
                                    },
                                    child: OzContainer(
                                      decoration: BoxDecoration(
                                          color: AppColors.appColor,
                                          borderRadius: BorderRadius.circular(
                                              HeightDimensions.h_10)),
                                      padding: EdgeInsets.only(
                                          top: HeightDimensions.h_12,
                                          bottom: HeightDimensions.h_12,
                                          left: WidthDimensions.w_25,
                                          right: WidthDimensions.w_25),
                                      child: OZTextWidget(
                                        title: 'Clock Out',
                                        style: AppTextStyle
                                            .themeBoldNormalTextStyle(
                                                fontSize: FontSize.sp_12,
                                                color: AppColors.white),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (getController.upcomingShift != null)
                            VerticalSpacing(height: HeightDimensions.h_20),
                          if (getController.upcomingShift != null)
                            OZTextWidget(
                                title: 'Upcoming Shift',
                                style: AppTextStyle.themeBoldSixTextStyle(
                                    fontSize: FontSize.sp_14)),
                          if (getController.upcomingShift != null)
                            Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Get.toNamed(AppRoutes.shiftDetail,
                                        arguments: {
                                          'shift': getController.upcomingShift
                                        });
                                  },
                                  child: OzContainer(
                                    padding: EdgeInsets.only(
                                        top: HeightDimensions.h_15,
                                        bottom: HeightDimensions.h_15,
                                        left: WidthDimensions.w_15,
                                        right: WidthDimensions.w_15),
                                    margin: EdgeInsets.only(
                                        top: HeightDimensions.h_8),
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        color:
                                            AppColors.appColor.withOpacity(0.1),
                                        border: Border.all(
                                            color: AppColors.appColor,
                                            width: 0.3),
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                OZTextWidget(
                                                    title: getController
                                                            .upcomingShift
                                                            ?.shiftStart
                                                            ?.toDateString(
                                                                DateFormats
                                                                    .eDDMMM) ??
                                                        '',
                                                    style: AppTextStyle
                                                        .themeBoldSixTextStyle(
                                                      fontSize: FontSize.sp_20,
                                                    )),
                                                HorizontalSpacing(
                                                    width:
                                                        WidthDimensions.w_15),
                                                OzContainer(
                                                  margin: EdgeInsets.only(
                                                      top:
                                                          HeightDimensions.h_5),
                                                  padding: EdgeInsets.only(
                                                      left: WidthDimensions.w_8,
                                                      right:
                                                          WidthDimensions.w_8,
                                                      top: HeightDimensions.h_2,
                                                      bottom:
                                                          HeightDimensions.h_2),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.appColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                  ),
                                                  child: Center(
                                                    child: OZTextWidget(
                                                        title:
                                                            '${(getController.upcomingShift?.workDuration ?? 0).getHoursFromMins()}',
                                                        style: AppTextStyle
                                                            .normalTextStyle(
                                                                FontSize.sp_13,
                                                                AppColors
                                                                    .white)),
                                                  ),
                                                )
                                              ],
                                            ),
                                            //const Icon(Icons.more_horiz),
                                          ],
                                        ),
                                        VerticalSpacing(
                                            height: HeightDimensions.h_10),
                                        Row(
                                          children: [
                                            SizedBox(
                                                height: HeightDimensions.h_15,
                                                width: HeightDimensions.h_15,
                                                child:
                                                    Image.asset(Images.watch)),
                                            HorizontalSpacing(
                                                width: WidthDimensions.w_5),
                                            OZTextWidget(
                                                title: getController
                                                    .getWorkTime(getController
                                                        .upcomingShift!),
                                                style: AppTextStyle
                                                    .normalTextStyle(
                                                        FontSize.sp_12,
                                                        AppColors.black)),
                                            HorizontalSpacing(
                                                width: WidthDimensions.w_10),
                                            OzContainer(
                                              height: HeightDimensions.h_10,
                                              width: 1,
                                              decoration: BoxDecoration(
                                                  color: AppColors.black
                                                      .withOpacity(0.3)),
                                            ),
                                            HorizontalSpacing(
                                                width: WidthDimensions.w_10),
                                            SizedBox(
                                                height: HeightDimensions.h_15,
                                                width: HeightDimensions.h_15,
                                                child: Image.asset(
                                                    Images.location)),
                                            HorizontalSpacing(
                                                width: WidthDimensions.w_5),
                                            OZTextWidget(
                                                title: getController
                                                        .upcomingShift
                                                        ?.siteCity ??
                                                    '',
                                                style: AppTextStyle
                                                    .normalTextStyle(
                                                        FontSize.sp_12,
                                                        AppColors.black)),
                                          ],
                                        ),
                                        VerticalSpacing(
                                            height: HeightDimensions.h_15),
                                        GestureDetector(
                                          onTap: () async {
                                            if (getController
                                                .isUpcomingDateToday()) {
                                              getController.actionType =
                                                  ShiftActionType.clockIn;
                                              final cameraPermissionStatus =
                                                  await Permission.camera
                                                      .request();
                                              final locaionEnabled =
                                                  await Permission
                                                      .locationWhenInUse
                                                      .serviceStatus
                                                      .isEnabled;
                                              final locationPermissionStatus =
                                                  await Permission.location
                                                      .request();
                                              if (cameraPermissionStatus ==
                                                      PermissionStatus.denied ||
                                                  cameraPermissionStatus ==
                                                      PermissionStatus
                                                          .permanentlyDenied) {
                                                if (context.mounted) {
                                                  showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return OzStaffDialog(
                                                          title:
                                                              "Enable camera access to Clock-In",
                                                          buttonTitle: 'Okay',
                                                          onTap: () {},
                                                        );
                                                      });
                                                }
                                              } else if (locationPermissionStatus ==
                                                      PermissionStatus.denied ||
                                                  cameraPermissionStatus ==
                                                      PermissionStatus
                                                          .permanentlyDenied ||
                                                  !locaionEnabled) {
                                                if (context.mounted) {
                                                  showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return OzStaffDialog(
                                                          title:
                                                              "Enable Location access to Clock-In",
                                                          buttonTitle: 'Okay',
                                                          onTap: () {},
                                                        );
                                                      });
                                                }
                                              } else {
                                                // if (permissionStatus) {
                                                await faceController
                                                    .cameraSetup(context);
                                                Timer(
                                                    const Duration(seconds: 1),
                                                    () {
                                                  Get.toNamed(
                                                    AppRoutes.facePunch,
                                                  )?.then((value) {
                                                    homeController
                                                        .fetchDashboard(
                                                            context);
                                                  });
                                                });
                                              }
                                            } else {
                                              showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return OzStaffDialog(
                                                      title:
                                                          "You can only clock-in on shift start date",
                                                      buttonTitle: 'Okay',
                                                      onTap: () {},
                                                    );
                                                  });
                                            }

                                            // }

                                            // TODO: When location manager integrated
                                            // showDialog(
                                            //     context: context,
                                            //     builder: (context) {
                                            //       return const OzStaffImageDialog(
                                            //         title: 'Sorry! Can’t Login ',
                                            //         subtitle:
                                            //             'You’re far from from your work\nlocation',
                                            //         image: Images.cantLogin,
                                            //         isLogout: true,
                                            //       );
                                            //     });
                                          },
                                          child: OzContainer(
                                            decoration: BoxDecoration(
                                                color: AppColors.appColor,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        HeightDimensions.h_10)),
                                            padding: EdgeInsets.only(
                                                top: HeightDimensions.h_10,
                                                bottom: HeightDimensions.h_10,
                                                left: WidthDimensions.w_25,
                                                right: WidthDimensions.w_25),
                                            child: OZTextWidget(
                                              title: 'Clock In',
                                              style: AppTextStyle
                                                  .themeBoldNormalTextStyle(
                                                      fontSize: FontSize.sp_12,
                                                      color: AppColors.white),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: HeightDimensions.h_5,
                                  right: -HeightDimensions.h_3,
                                  child: GestureDetector(
                                    onTap: () {
                                      getController.openMap(context,
                                          getController.upcomingShift!);
                                    },
                                    child: SizedBox(
                                      height: HeightDimensions.h_50,
                                      child: Image.asset(Images.directions),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          if (getController.isCheckStartApplicable(
                              getController.upcomingShift))
                            VerticalSpacing(height: HeightDimensions.h_10),
                          if (getController.isCheckStartApplicable(
                              getController.upcomingShift))
                            OzContainer(
                              padding: EdgeInsets.only(
                                left: WidthDimensions.w_15,
                                right: WidthDimensions.w_15,
                                top: HeightDimensions.h_12,
                                bottom: HeightDimensions.h_12,
                              ),
                              decoration: BoxDecoration(
                                  color: AppColors.pinkLight,
                                  border: Border.all(
                                      color: AppColors.red, width: 0.3),
                                  borderRadius: BorderRadius.circular(15)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        height: HeightDimensions.h_20,
                                        width: HeightDimensions.h_20,
                                        child: Image.asset(Images.redBell),
                                      ),
                                      HorizontalSpacing(
                                          width: WidthDimensions.w_5),
                                      OZTextWidget(
                                          title: 'You have shift in 1 hours ',
                                          style:
                                              AppTextStyle.normalLightTextStyle(
                                                  FontSize.sp_10,
                                                  AppColors.black)),
                                    ],
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return OzStaffImageDialog(
                                              title: 'Check-Start Alert',
                                              subtitle:
                                                  'Are you going for your shift? ',
                                              doubleEnable: true,
                                              onPositiveTap: () {
                                                homeController
                                                    .updateUpcomingShiftCheckStart(
                                                        context,
                                                        'accepted',
                                                        '');
                                              },
                                              onNegativeTap: () {
                                                showDialog(
                                                  barrierDismissible: false,
                                                  context: context,
                                                  builder:
                                                      (BuildContext context2) {
                                                    return OzStaffCheckDialog(
                                                      value: true,
                                                      reason:
                                                          LocalStorage.getList(
                                                              GetXStorageConstants
                                                                  .reasonList),
                                                      onClose: () {},
                                                      onSubmit: (reason) async {
                                                        await homeController
                                                            .updateUpcomingShiftCheckStart(
                                                                context,
                                                                'rejected',
                                                                reason);
                                                        if (context.mounted) {
                                                          homeController
                                                              .fetchDashboard(
                                                                  context);
                                                        }
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            );
                                          });
                                    },
                                    child: OzContainer(
                                        padding: EdgeInsets.zero,
                                        decoration: const BoxDecoration(
                                            border: Border(
                                                bottom: BorderSide(
                                                    color: AppColors.red,
                                                    width: 0.5))),
                                        child: OZTextWidget(
                                            title: 'Check-Start',
                                            style: AppTextStyle.normalTextStyle(
                                                FontSize.sp_10,
                                                AppColors.red))),
                                  ),
                                ],
                              ),
                            ),
                          if (getController.nextShift != null)
                            VerticalSpacing(height: HeightDimensions.h_20),
                          if (getController.nextShift != null)
                            OZTextWidget(
                                title: 'Next Shift',
                                style: AppTextStyle.themeBoldSixTextStyle(
                                    fontSize: FontSize.sp_14)),
                          if (getController.nextShift != null)
                            GestureDetector(
                              onTap: () {
                                Get.toNamed(AppRoutes.shiftDetail, arguments: {
                                  'shift': getController.nextShift
                                });
                              },
                              child: OzContainer(
                                padding: EdgeInsets.only(
                                    top: HeightDimensions.h_15,
                                    bottom: HeightDimensions.h_15,
                                    left: WidthDimensions.w_15,
                                    right: WidthDimensions.w_15),
                                margin:
                                    EdgeInsets.only(top: HeightDimensions.h_8),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    color: AppColors.borderColorLight,
                                    border:
                                        Border.all(color: AppColors.lightGrey),
                                    borderRadius: BorderRadius.circular(20)),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            OZTextWidget(
                                                title: getController
                                                        .nextShift?.shiftStart
                                                        ?.toDateString(
                                                            DateFormats
                                                                .eDDMMM) ??
                                                    '',
                                                style: AppTextStyle
                                                    .themeBoldNormalTextStyle(
                                                  fontSize: FontSize.sp_20,
                                                )),
                                            HorizontalSpacing(
                                                width: WidthDimensions.w_10),
                                            OzContainer(
                                              margin: EdgeInsets.only(
                                                  top: HeightDimensions.h_5),
                                              padding: EdgeInsets.only(
                                                  left: WidthDimensions.w_8,
                                                  right: WidthDimensions.w_8,
                                                  top: HeightDimensions.h_2,
                                                  bottom: HeightDimensions.h_2),
                                              decoration: BoxDecoration(
                                                color: AppColors.appColor,
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: Center(
                                                child: OZTextWidget(
                                                    title:
                                                        '${(getController.nextShift?.workDuration ?? 0).getHoursFromMins()}',
                                                    style: AppTextStyle
                                                        .normalTextStyle(
                                                            FontSize.sp_13,
                                                            AppColors.white)),
                                              ),
                                            )
                                          ],
                                        ),
                                        //const Icon(Icons.more_horiz),
                                      ],
                                    ),
                                    VerticalSpacing(
                                        height: HeightDimensions.h_10),
                                    Row(
                                      children: [
                                        SizedBox(
                                            height: HeightDimensions.h_15,
                                            width: HeightDimensions.h_15,
                                            child: Image.asset(Images.watch)),
                                        HorizontalSpacing(
                                            width: WidthDimensions.w_5),
                                        OZTextWidget(
                                            title: getController.getWorkTime(
                                                getController.nextShift!),
                                            style: AppTextStyle.normalTextStyle(
                                                FontSize.sp_12,
                                                AppColors.black)),
                                        HorizontalSpacing(
                                            width: WidthDimensions.w_10),
                                        OzContainer(
                                          height: HeightDimensions.h_10,
                                          width: 1,
                                          decoration: BoxDecoration(
                                              color: AppColors.black
                                                  .withOpacity(0.3)),
                                        ),
                                        HorizontalSpacing(
                                            width: WidthDimensions.w_10),
                                        SizedBox(
                                            height: HeightDimensions.h_15,
                                            width: HeightDimensions.h_15,
                                            child:
                                                Image.asset(Images.location)),
                                        HorizontalSpacing(
                                            width: WidthDimensions.w_5),
                                        OZTextWidget(
                                            title: getController
                                                    .nextShift?.siteCity ??
                                                '',
                                            style: AppTextStyle.normalTextStyle(
                                                FontSize.sp_12,
                                                AppColors.black)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          if (getController.nextShift != null ||
                              getController.ongoingShift != null ||
                              getController.upcomingShift != null)
                            VerticalSpacing(height: HeightDimensions.h_20),
                          if (getController.nextShift != null ||
                              getController.ongoingShift != null ||
                              getController.upcomingShift != null)
                            OZTextWidget(
                                title: 'Weekly Shift',
                                style: AppTextStyle.themeBoldSixTextStyle(
                                    fontSize: FontSize.sp_14)),
                          if (getController.nextShift != null ||
                              getController.ongoingShift != null ||
                              getController.upcomingShift != null)
                            GestureDetector(
                              onTap: () {
                                Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            DashBoard(index: 2)));
                              },
                              child: CalenderView(
                                hoursWorked: getController.hoursWorked ?? 0,
                                totalHours: getController.hoursTotal ?? 0,
                              ),
                            ),
                          if (tempFlag)
                            VerticalSpacing(height: HeightDimensions.h_12),
                          if (tempFlag)
                            OzContainer(
                              padding: EdgeInsets.only(
                                  left: WidthDimensions.w_10,
                                  right: WidthDimensions.w_15,
                                  top: HeightDimensions.h_10,
                                  bottom: HeightDimensions.h_10),
                              decoration: BoxDecoration(
                                  color: AppColors.appColor,
                                  borderRadius: BorderRadius.circular(
                                      HeightDimensions.h_12)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Stack(
                                        children: [
                                          Positioned(
                                            top: HeightDimensions.h_15,
                                            left: WidthDimensions.w_15,
                                            child: SizedBox(
                                              height: HeightDimensions.h_45,
                                              width: HeightDimensions.h_50,
                                              child: Image.asset(Images.vector),
                                            ),
                                          ),
                                          SizedBox(
                                            height: HeightDimensions.h_60,
                                            width: HeightDimensions.h_60,
                                            child: Image.asset(Images.speaker),
                                          ),
                                        ],
                                      ),
                                      HorizontalSpacing(
                                          width: WidthDimensions.w_10),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          OZTextWidget(
                                              title: 'Messages',
                                              style: AppTextStyle
                                                  .themeBoldNormalTextStyle(
                                                      fontSize: FontSize.sp_16,
                                                      color: AppColors.white)),
                                          OZTextWidget(
                                              title:
                                                  'Your Shift is ready for 7-4 PM',
                                              style: AppTextStyle
                                                  .normalLightTextStyle(
                                                      FontSize.sp_10,
                                                      AppColors.white)),
                                        ],
                                      ),
                                    ],
                                  ),
                                  OzContainer(
                                    height: HeightDimensions.h_33,
                                    width: HeightDimensions.h_33,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.appColorLight),
                                    child: Icon(
                                      Icons.arrow_forward_ios_outlined,
                                      color: AppColors.white,
                                      size: HeightDimensions.h_12,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          if (getController.jobsList.isNotEmpty &&
                              getController.nextShift == null)
                            VerticalSpacing(height: HeightDimensions.h_25),
                          if (getController.jobsList.isNotEmpty &&
                              getController.nextShift == null)
                            OZTextWidget(
                                title: 'Jobs you may like',
                                style: AppTextStyle.themeBoldSixTextStyle(
                                    fontSize: FontSize.sp_14,
                                    color: AppColors.blackButton)),
                          VerticalSpacing(height: HeightDimensions.h_8),
                          if (getController.jobsList.isNotEmpty &&
                              getController.nextShift == null)
                            ListView.builder(
                                itemCount: getController.jobsList.length,
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (c, i) {
                                  final job = getController.jobsList[i];
                                  return GestureDetector(
                                    onTap: () => Get.toNamed(
                                        AppRoutes.jobDetail,
                                        arguments: {
                                          'job': job,
                                        }),
                                    child: OzContainer(
                                      margin: EdgeInsets.only(
                                          bottom: HeightDimensions.h_10),
                                      width: double.infinity,
                                      padding: EdgeInsets.only(
                                          left: WidthDimensions.w_15,
                                          right: WidthDimensions.w_12,
                                          top: HeightDimensions.h_15,
                                          bottom: HeightDimensions.h_15),
                                      decoration: BoxDecoration(
                                          color: AppColors.borderColorLight,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          border: Border.all(
                                              color: AppColors.lightGrey)),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          OZTextWidget(
                                              title: job.title ?? '',
                                              maxLines: 2,
                                              style: AppTextStyle
                                                  .themeBoldSixTextStyle(
                                                      fontSize: FontSize.sp_20,
                                                      color: AppColors.black)),
                                          VerticalSpacing(
                                              height: HeightDimensions.h_6),
                                          OZTextWidget(
                                            title: job.shortDescription ?? '',
                                            maxLines: 5,
                                            style: AppTextStyle.normalTextStyle(
                                                FontSize.sp_12,
                                                AppColors.blackLight
                                                    .withOpacity(0.8)),
                                          ),
                                          VerticalSpacing(
                                              height: HeightDimensions.h_13),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                  height: HeightDimensions.h_15,
                                                  width: HeightDimensions.h_15,
                                                  child: Image.asset(
                                                      Images.calender)),
                                              HorizontalSpacing(
                                                  width: WidthDimensions.w_5),
                                              OZTextWidget(
                                                  title: job.publishDate
                                                          ?.toDateString(DateFormats
                                                              .ddMMMWithSpace) ??
                                                      '',
                                                  maxLines: 2,
                                                  style: AppTextStyle
                                                      .normalTextStyle(
                                                          FontSize.sp_10,
                                                          AppColors.black)),
                                              HorizontalSpacing(
                                                  width: WidthDimensions.w_10),
                                              OzContainer(
                                                height: HeightDimensions.h_10,
                                                width: 1,
                                                decoration: BoxDecoration(
                                                    color: AppColors.black
                                                        .withOpacity(0.3)),
                                              ),
                                              HorizontalSpacing(
                                                  width: WidthDimensions.w_10),
                                              SizedBox(
                                                  height: HeightDimensions.h_15,
                                                  width: HeightDimensions.h_15,
                                                  child: Image.asset(
                                                      Images.watch)),
                                              HorizontalSpacing(
                                                  width: WidthDimensions.w_5),
                                              Expanded(
                                                child: OZTextWidget(
                                                    title: job.type ?? '',
                                                    maxLines: 2,
                                                    style: AppTextStyle
                                                        .normalTextStyle(
                                                            FontSize.sp_10,
                                                            AppColors.black)),
                                              ),
                                              HorizontalSpacing(
                                                  width: WidthDimensions.w_10),
                                              OzContainer(
                                                height: HeightDimensions.h_10,
                                                width: 1,
                                                decoration: BoxDecoration(
                                                    color: AppColors.black
                                                        .withOpacity(0.3)),
                                              ),
                                              HorizontalSpacing(
                                                  width: WidthDimensions.w_10),
                                              SizedBox(
                                                  height: HeightDimensions.h_15,
                                                  width: HeightDimensions.h_15,
                                                  child: Image.asset(
                                                      Images.location)),
                                              HorizontalSpacing(
                                                  width: WidthDimensions.w_5),
                                              Expanded(
                                                child: OZTextWidget(
                                                    title:
                                                        job.locationName ?? '',
                                                    maxLines: 2,
                                                    style: AppTextStyle
                                                        .normalTextStyle(
                                                            FontSize.sp_10,
                                                            AppColors.black)),
                                              ),
                                            ],
                                          ),
                                          VerticalSpacing(
                                              height: HeightDimensions.h_15),
                                          Row(
                                            children: [
                                              OZTextWidget(
                                                title:
                                                    '\$${job.minSalary}-\$${job.maxSalary}/hr',
                                                style: AppTextStyle
                                                    .themeBoldInterTextStyle(
                                                        fontSize:
                                                            FontSize.sp_18,
                                                        color: AppColors
                                                            .blackButton),
                                              ),
                                              if (job.tenure != null)
                                                HorizontalSpacing(
                                                    width:
                                                        WidthDimensions.w_15),
                                              if (job.tenure != null)
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                      top:
                                                          HeightDimensions.h_6),
                                                  child: OZTextWidget(
                                                      title: job.tenure ??
                                                          'For 2 Months',
                                                      style: AppTextStyle
                                                          .normalTextStyle(
                                                              FontSize.sp_12,
                                                              AppColors
                                                                  .appColor)),
                                                ),
                                            ],
                                          ),
                                          VerticalSpacing(
                                              height: HeightDimensions.h_8),
                                        ],
                                      ),
                                    ),
                                  );
                                })
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          GetBuilder(
            id: ControllerBuilders.homeController,
            init: homeController,
            builder: (controller) {
              return Center(
                child: controller.isLoading
                    ? const OZActivityIndicator()
                    : const SizedBox.shrink(),
              );
            },
          )
        ],
      ),
    );
  }
}
