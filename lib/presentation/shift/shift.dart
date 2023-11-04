import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/shift/shift_controller.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class Shift extends StatelessWidget {
  const Shift({super.key});

  @override
  Widget build(BuildContext context) {
    final ShiftController shiftController = Get.put(ShiftController());
    return GetBuilder(
      init: shiftController,
      id: ControllerBuilders.shiftController,
      builder: (controller) {
        return OZScaffold(
            backgroundColor: AppColors.white,
            appBar: PreferredSize(
                preferredSize: Size.fromHeight(HeightDimensions.h_60),
                child: const OzAppBar(title: 'Shift')),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                    left: WidthDimensions.w_10, right: WidthDimensions.w_10),
                child: Column(children: [
                  VerticalSpacing(height: HeightDimensions.h_20),
                  OzContainer(
                    padding: EdgeInsets.only(
                        left: WidthDimensions.w_5,
                        right: WidthDimensions.w_5,
                        top: HeightDimensions.h_5,
                        bottom: HeightDimensions.h_5),
                    decoration: BoxDecoration(
                        color: AppColors.borderColorLight,
                        borderRadius: BorderRadius.circular(12)),
                    width: double.infinity,
                    child: Row(
                      children: [
                        Expanded(
                            child: GestureDetector(
                          onTap: () {
                            controller.onPrevious();
                          },
                          child: OzContainer(
                            padding: EdgeInsets.only(
                                top: HeightDimensions.h_8,
                                bottom: HeightDimensions.h_8),
                            decoration: BoxDecoration(
                                color: controller.previous
                                    ? AppColors.appColor
                                    : AppColors.borderColorLight,
                                borderRadius: BorderRadius.circular(12)),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  OZTextWidget(
                                    title: 'Previous',
                                    style: AppTextStyle.normalTextStyle(
                                            FontSize.sp_13,
                                            controller.previous
                                                ? AppColors.white
                                                : Colors.black)
                                        .copyWith(height: 1),
                                  ),
                                  OZTextWidget(
                                    title: 'Week',
                                    style: AppTextStyle.normalTextStyle(
                                            FontSize.sp_13,
                                            controller.previous
                                                ? AppColors.white
                                                : Colors.black)
                                        .copyWith(height: 1),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )),
                        Expanded(
                            child: GestureDetector(
                          onTap: () {
                            controller.onCurrent();
                          },
                          child: OzContainer(
                            padding: EdgeInsets.only(
                                top: HeightDimensions.h_8,
                                bottom: HeightDimensions.h_8),
                            decoration: BoxDecoration(
                                color: controller.current
                                    ? AppColors.appColor
                                    : AppColors.borderColorLight,
                                borderRadius: BorderRadius.circular(12)),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  OZTextWidget(
                                    title: 'Current',
                                    style: AppTextStyle.normalTextStyle(
                                            FontSize.sp_13,
                                            controller.current
                                                ? AppColors.white
                                                : Colors.black)
                                        .copyWith(height: 1),
                                  ),
                                  OZTextWidget(
                                    title: 'Week',
                                    style: AppTextStyle.normalTextStyle(
                                            FontSize.sp_13,
                                            controller.current
                                                ? AppColors.white
                                                : Colors.black)
                                        .copyWith(height: 1),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )),
                        Expanded(
                            child: GestureDetector(
                                onTap: () {
                                  controller.onNext();
                                },
                                child: OzContainer(
                                  padding: EdgeInsets.only(
                                      top: HeightDimensions.h_8,
                                      bottom: HeightDimensions.h_8),
                                  decoration: BoxDecoration(
                                      color: controller.next
                                          ? AppColors.appColor
                                          : AppColors.borderColorLight,
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        OZTextWidget(
                                          title: 'Next',
                                          style: AppTextStyle.normalTextStyle(
                                                  FontSize.sp_13,
                                                  controller.next
                                                      ? AppColors.white
                                                      : Colors.black)
                                              .copyWith(height: 1),
                                        ),
                                        OZTextWidget(
                                          title: 'Week',
                                          style: AppTextStyle.normalTextStyle(
                                                  FontSize.sp_13,
                                                  controller.next
                                                      ? AppColors.white
                                                      : Colors.black)
                                              .copyWith(height: 1),
                                        ),
                                      ],
                                    ),
                                  ),
                                ))),
                      ],
                    ),
                  ),
                  VerticalSpacing(height: HeightDimensions.h_15),
                  ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 5,
                      itemBuilder: (c, i) {
                        return GestureDetector(
                          onTap: () => Get.toNamed(AppRoutes.shiftDetail),
                          child: OzContainer(
                            padding: EdgeInsets.only(
                                top: HeightDimensions.h_15,
                                bottom: HeightDimensions.h_15,
                                left: WidthDimensions.w_15,
                                right: WidthDimensions.w_15),
                            margin: EdgeInsets.only(top: HeightDimensions.h_15),
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: AppColors.appColor.withOpacity(0.1),
                                border: Border.all(color: AppColors.appColor),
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
                                            title: 'Mon, 19 Jul',
                                            style: AppTextStyle
                                                .themeBoldNormalTextStyle(
                                              fontSize: FontSize.sp_22,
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
                                                title: '9 hrs',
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
                                VerticalSpacing(height: HeightDimensions.h_10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                        height: HeightDimensions.h_15,
                                        width: HeightDimensions.h_15,
                                        child: Image.asset(Images.watch)),
                                    HorizontalSpacing(
                                        width: WidthDimensions.w_5),
                                    OZTextWidget(
                                        title: '09:00 AM to 06:00 PM',
                                        style: AppTextStyle.normalTextStyle(
                                            FontSize.sp_10, AppColors.black)),
                                    HorizontalSpacing(
                                        width: WidthDimensions.w_10),
                                    OzContainer(
                                      height: HeightDimensions.h_10,
                                      width: 1,
                                      decoration: BoxDecoration(
                                          color:
                                              AppColors.black.withOpacity(0.3)),
                                    ),
                                    HorizontalSpacing(
                                        width: WidthDimensions.w_10),
                                    SizedBox(
                                        height: HeightDimensions.h_15,
                                        width: HeightDimensions.h_15,
                                        child: Image.asset(Images.location)),
                                    HorizontalSpacing(
                                        width: WidthDimensions.w_5),
                                    Expanded(
                                      child: OZTextWidget(
                                          title: 'Port Melbourne',
                                          maxLines: 2,
                                          style: AppTextStyle.normalTextStyle(
                                              FontSize.sp_10, AppColors.black)),
                                    ),
                                  ],
                                ),
                                VerticalSpacing(height: HeightDimensions.h_10)
                              ],
                            ),
                          ),
                        );
                      })
                ]),
              ),
            ));
      },
    );
  }
}
