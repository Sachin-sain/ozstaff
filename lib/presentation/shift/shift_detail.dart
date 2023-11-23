import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';
import 'package:ozstaff/presentation/home/home_controller.dart';
import 'package:ozstaff/presentation/shift/shift_controller.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/Oz_staff_dailog.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class ShiftDetail extends StatefulWidget {
  const ShiftDetail({super.key});

  @override
  State<ShiftDetail> createState() => _ShiftDetailState();
}

class _ShiftDetailState extends State<ShiftDetail> {
  WeeklyShift? shift;
  bool inDays = false;
  final HomeController homeController = Get.put(HomeController());
  final ShiftController shiftController = Get.put(ShiftController());

  @override
  void initState() {
    shift = Get.arguments['shift'];
    inDays = Get.arguments['inDays'] ?? false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        id: ControllerBuilders.shiftDetailsController,
        init: shiftController,
        builder: (controller) {
          return OZScaffold(
              bottomNavigationBar:
                  (shift?.isShiftAccepted ?? '').contains('pending')
                      ? Padding(
                          padding: EdgeInsets.only(
                              left: WidthDimensions.w_15,
                              right: WidthDimensions.w_15,
                              bottom: HeightDimensions.h_15),
                          child: Row(
                            children: [
                              Expanded(
                                  child: OzTextButton(
                                      height: HeightDimensions.h_45,
                                      padding: EdgeInsets.zero,
                                      title: "Yes",
                                      margin: EdgeInsets.zero,
                                      buttonColor: AppColors.appColor,
                                      fontSize: FontSize.sp_14,
                                      onTap: () {
                                        controller.updateShift(
                                            context,
                                            'accepted',
                                            '${shift?.id ?? 0}',
                                            '');
                                      })),
                              HorizontalSpacing(width: WidthDimensions.w_10),
                              Expanded(
                                  child: OzTextButton(
                                      height: HeightDimensions.h_45,
                                      borderColor:
                                          AppColors.appColor.withOpacity(0.3),
                                      textColor: AppColors.appColor,
                                      title: "Pass",
                                      margin: EdgeInsets.zero,
                                      buttonColor:
                                          AppColors.appColor.withOpacity(0.1),
                                      fontSize: FontSize.sp_14,
                                      onTap: () {
                                        showDialog(
                                          barrierDismissible: false,
                                          context: context,
                                          builder: (BuildContext context2) {
                                            return OzStaffCheckDialog(
                                              value: true,
                                              reason: LocalStorage
                                                  .getAvailabilityReasons(),
                                              // LocalStorage.getList(
                                              //   GetXStorageConstants.reasonList),
                                              onClose: () {},
                                              onSubmit: (reason) async {
                                                await controller.updateShift(
                                                    context,
                                                    'rejected',
                                                    '${shift?.id ?? 0}',
                                                    reason);
                                              },
                                            );
                                          },
                                        );
                                      })),
                            ],
                          ),
                        )
                      : null,
              safeArea: AppColors.white,
              appBar: PreferredSize(
                  preferredSize: Size.fromHeight(HeightDimensions.h_50),
                  child: Stack(
                    children: [
                      const OzAppBar(title: 'Shift Detail', backButton: true),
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
                  SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: WidthDimensions.w_20,
                          right: WidthDimensions.w_15),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            VerticalSpacing(height: HeightDimensions.h_20),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                OzContainer(
                                  height: HeightDimensions.h_40,
                                  width: HeightDimensions.h_40,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          HeightDimensions.h_10),
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: NetworkImage(
                                              LocalStorage.getString(
                                                  GetXStorageConstants
                                                      .profilePic)))),
                                ),
                                HorizontalSpacing(width: WidthDimensions.w_12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    OZTextWidget(
                                        title: LocalStorage.getString(
                                            GetXStorageConstants.userName),
                                        style: AppTextStyle
                                            .themeBoldNormalTextStyle(
                                                fontSize: FontSize.sp_20)),
                                    OZTextWidget(
                                        title: LocalStorage.getString(
                                            GetXStorageConstants.email),
                                        style:
                                            AppTextStyle.normalLightTextStyle(
                                                FontSize.sp_10,
                                                AppColors.blackLight)),
                                  ],
                                ),
                              ],
                            ),
                            VerticalSpacing(height: HeightDimensions.h_15),
                            OZTextWidget(
                                title:
                                    'Time to Gear Up! We’ve got the dates on your\nupcoming shift.',
                                style: AppTextStyle.normalLightTextStyle(
                                    FontSize.sp_12, AppColors.blackLight)),
                            VerticalSpacing(height: HeightDimensions.h_15),
                            OzContainer(
                              padding: EdgeInsets.only(
                                  left: WidthDimensions.w_20,
                                  top: HeightDimensions.h_15,
                                  bottom: HeightDimensions.h_15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    HeightDimensions.h_15),
                                color: AppColors.appColor.withOpacity(0.1),
                                border: Border.all(
                                    color: AppColors.appColor.withOpacity(0.4)),
                              ),
                              child: Column(
                                children: [
                                  buildRow(
                                      'Company :',
                                      (shift?.companyName ?? '')
                                          .capitalizeFirstChar()),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  buildRow('Site :', shift?.siteName ?? ''),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  buildRow('Department :',
                                      shift?.departmentName ?? ''),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  buildRow(
                                      'Address :',
                                      shift?.siteShowAddress
                                              ?.capitalizeFirstChar() ??
                                          ''),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  buildRow(
                                      'Report to :',
                                      (shift?.supervisorName ?? '')
                                          .capitalizeFirstChar()),

                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  buildRow(
                                    'Date :',
                                    shift != null
                                        ? shiftController
                                            .getShiftDateFormatted(shift!)
                                        : '',
                                  ),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  buildRow(
                                      'Shift :',
                                      shiftController.getWorkTime(WeeklyShift(
                                          shiftStart: shift!.shiftStart,
                                          shiftEnd: shift!.shiftEnd))),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  buildRow(
                                      'Duration : ',
                                      shiftController.getWorkDuration(
                                          shift!, inDays)),

                                  VerticalSpacing(
                                      height: HeightDimensions.h_10),
                                  buildRow('Position :', shift?.position ?? '')

                                  // VerticalSpacing(height: HeightDimensions.h_10),
                                  // buildRow('Pay rate :', '\$24/hr'),
                                ],
                              ),
                            ),
                            VerticalSpacing(height: HeightDimensions.h_15),
                            if ((shift?.isShiftAccepted ?? '').contains(
                                'pending'))
                              Flexible(
                                  child: OZTextWidget(
                                      textOverflow: TextOverflow.visible,
                                      title:
                                          'We are all counting on you so if you accept, bring nothing less than your A-game, and GO CRUSIT LEGEND',
                                      style: AppTextStyle.normalLightTextStyle(
                                          FontSize.sp_12,
                                          AppColors.blackLight))),
                            if ((shift?.isShiftAccepted ?? '')
                                .contains('pending'))
                              VerticalSpacing(height: HeightDimensions.h_8),
                            Flexible(
                                child: OZTextWidget(
                                    textOverflow: TextOverflow.visible,
                                    title:
                                        '#Link to Ozstaff onsite policy (attendance, parking, PPE etc)',
                                    style:
                                        AppTextStyle.themeBoldNormalTextStyle(
                                            fontSize: FontSize.sp_12,
                                            color: AppColors.blackLight))),
                            VerticalSpacing(height: HeightDimensions.h_15),
                            if ((shift?.isShiftAccepted ?? '')
                                .contains('pending'))
                              Row(
                                children: [
                                  OZTextWidget(
                                      title: 'Please press',
                                      style: AppTextStyle.normalLightTextStyle(
                                          FontSize.sp_12,
                                          AppColors.blackLight)),
                                  HorizontalSpacing(width: WidthDimensions.w_3),
                                  OZTextWidget(
                                      title: 'YES',
                                      style:
                                          AppTextStyle.themeBoldNormalTextStyle(
                                              fontSize: FontSize.sp_12,
                                              color: AppColors.black)),
                                  HorizontalSpacing(width: WidthDimensions.w_3),
                                  OZTextWidget(
                                      title: 'to confirm or ',
                                      style: AppTextStyle.normalLightTextStyle(
                                          FontSize.sp_12,
                                          AppColors.blackLight)),
                                  HorizontalSpacing(width: WidthDimensions.w_3),
                                  OZTextWidget(
                                      title: 'PASS',
                                      style:
                                          AppTextStyle.themeBoldNormalTextStyle(
                                              fontSize: FontSize.sp_12,
                                              color: AppColors.black)),
                                  HorizontalSpacing(width: WidthDimensions.w_3),
                                  OZTextWidget(
                                      title: 'to cancel shift .',
                                      style: AppTextStyle.normalLightTextStyle(
                                          FontSize.sp_12,
                                          AppColors.blackLight)),
                                ],
                              ),
                            const Spacer(),
                          ],
                        ),
                      ),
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

  Row buildRow(String title, String name) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: OZTextWidget(
              title: title,
              style: AppTextStyle.normalTextStyle(
                  FontSize.sp_11, AppColors.appColor)),
        ),
        Expanded(
          child: OZTextWidget(
              textAlign: TextAlign.start,
              title: name,
              maxLines: 5,
              style: AppTextStyle.themeBoldNormalTextStyle(
                  fontSize: FontSize.sp_11, color: AppColors.black)),
        ),
        HorizontalSpacing(width: WidthDimensions.w_40)
      ],
    );
  }
}
