import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/remote/models/response/availability_response.dart';
import 'package:ozstaff/presentation/home/home_controller.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:ozstaff/widgets/spacing.dart';

import '../datasource/remote/models/response/otp_response.dart';

class OzStaffDialog extends StatelessWidget {
  final String title;
  final double? fontSize;
  final String? buttonTitle;
  final bool doubleEnable;
  final String? logout;
  final String? cancel;
  final bool loading;
  final void Function()? onTap;
  final void Function()? onTap2;
  final void Function()? onTapCross;

  const OzStaffDialog(
      {super.key,
      required this.title,
      this.fontSize,
      this.buttonTitle,
      this.doubleEnable = false,
      this.logout,
      this.cancel,
      this.loading = false,
      this.onTap,
      this.onTapCross,
      this.onTap2});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.all(Radius.circular(HeightDimensions.h_15))),
        contentPadding: EdgeInsets.only(
            top: HeightDimensions.h_10,
            left: WidthDimensions.w_20,
            right: WidthDimensions.w_10,
            bottom: HeightDimensions.h_10),
        content: SizedBox(
          width: WidthDimensions.w_300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              GestureDetector(
                onTap: () {
                  if (onTapCross != null) {
                    onTapCross!();
                  }
                  Navigator.of(context).pop();
                },
                child: Align(
                  alignment: Alignment.topRight,
                  child: SizedBox(
                    height: HeightDimensions.h_50,
                    width: HeightDimensions.h_50,
                    child: Image.asset(Images.closeIcon),
                  ),
                ),
              ),
              VerticalSpacing(height: HeightDimensions.h_15),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(right: WidthDimensions.w_15),
                  child: OZTextWidget(
                      textAlign: TextAlign.center,
                      textOverflow: TextOverflow.visible,
                      title: title,
                      style: AppTextStyle.themeBoldSixTextStyle(
                          fontSize: fontSize ?? FontSize.sp_14)),
                ),
              ),
              VerticalSpacing(height: HeightDimensions.h_25),
              doubleEnable
                  ? Padding(
                      padding: EdgeInsets.only(
                          left: WidthDimensions.w_15,
                          right: WidthDimensions.w_15),
                      child: Row(
                        children: [
                          Expanded(
                              child: OzTextButton(
                                  loading: loading,
                                  loadingColor: Colors.white,
                                  height: HeightDimensions.h_45,
                                  padding: EdgeInsets.zero,
                                  title: logout ?? "Yes",
                                  margin: EdgeInsets.zero,
                                  buttonColor: AppColors.appColor,
                                  fontSize: FontSize.sp_15,
                                  onTap: onTap)),
                          HorizontalSpacing(width: WidthDimensions.w_10),
                          Expanded(
                              child: OzTextButton(
                                  height: HeightDimensions.h_45,
                                  borderColor:
                                      AppColors.appColor.withOpacity(0.3),
                                  textColor: AppColors.appColor,
                                  title: cancel ?? "No",
                                  margin: EdgeInsets.zero,
                                  buttonColor:
                                      AppColors.appColor.withOpacity(0.1),
                                  fontSize: FontSize.sp_15,
                                  onTap: onTap2)),
                        ],
                      ),
                    )
                  : Padding(
                      padding: EdgeInsets.only(right: WidthDimensions.w_15),
                      child: OzTextButton(
                          onTap: () {
                            Navigator.pop(context);
                            if (onTap != null) {
                              onTap!();
                            }
                          },
                          
                          title: buttonTitle ?? 'view', 
                          margin: EdgeInsets.zero,
                          buttonColor: AppColors.appColor,
                          height: HeightDimensions.h_45),
                    ),
              VerticalSpacing(height: HeightDimensions.h_15),
            ],
          ),
        ),
      ),
    );
  }
}

class OzStaffDialogWithRichText extends StatelessWidget {
  final String title;
  final String? buttonTitle;
  final RichText? richText;

  final void Function()? onTap;
  final void Function()? onTapCross;

  const OzStaffDialogWithRichText({
    super.key,
    required this.title,
    this.buttonTitle,
    this.richText,
    this.onTap,
    this.onTapCross,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.all(Radius.circular(HeightDimensions.h_15))),
        contentPadding: EdgeInsets.only(
            top: HeightDimensions.h_10,
            left: WidthDimensions.w_20,
            right: WidthDimensions.w_10,
            bottom: HeightDimensions.h_10),
        content: SizedBox(
          width: WidthDimensions.w_300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              GestureDetector(
                onTap: () {
                  if (onTapCross != null) {
                    onTapCross!();
                  }
                  Navigator.of(context).pop();
                },
                child: Align(
                  alignment: Alignment.topRight,
                  child: SizedBox(
                    height: HeightDimensions.h_50,
                    width: HeightDimensions.h_50,
                    child: Image.asset(Images.closeIcon),
                  ),
                ),
              ),
              VerticalSpacing(height: HeightDimensions.h_15),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(right: WidthDimensions.w_15),
                  child: OZTextWidget(
                      textAlign: TextAlign.center,
                      textOverflow: TextOverflow.visible,
                      title: title,
                      style: AppTextStyle.themeBoldSixTextStyle(
                          fontSize: FontSize.sp_14)),
                ),
              ),
              if (richText != null)
                VerticalSpacing(height: HeightDimensions.h_30),
              if (richText != null) richText!,
              VerticalSpacing(height: HeightDimensions.h_25),
              Padding(
                padding: EdgeInsets.only(right: WidthDimensions.w_15),
                child: OzTextButton(
                    onTap: () {
                      Navigator.pop(context);
                      if (onTap != null) {
                        onTap!();
                      }
                    },
                    title: buttonTitle ?? 'view',
                    margin: EdgeInsets.zero,
                    buttonColor: AppColors.appColor,
                    height: HeightDimensions.h_45),
              ),
              VerticalSpacing(height: HeightDimensions.h_15),
            ],
          ),
        ),
      ),
    );
  }
}

class OzStaffCheckDialog extends StatefulWidget {
  final List<AvailabilityReason> reason;
  final bool value;
  Function() onClose;
  Function(String) onSubmit;

  OzStaffCheckDialog(
      {super.key,
      required this.reason,
      required this.value,
      required this.onSubmit,
      required this.onClose});

  @override
  State<OzStaffCheckDialog> createState() => _OzStaffCheckDialogState();
}

class _OzStaffCheckDialogState extends State<OzStaffCheckDialog> {
  final SwitchController switchController = Get.put(SwitchController());
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaY: 4, sigmaX: 4),
      child: AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.all(Radius.circular(HeightDimensions.h_15))),
        contentPadding: EdgeInsets.only(
            top: HeightDimensions.h_10,
            left: WidthDimensions.w_20,
            right: WidthDimensions.w_10,
            bottom: HeightDimensions.h_10),
        content: SizedBox(
          width: WidthDimensions.w_300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OZTextWidget(
                      title: 'Select Reason',
                      style: AppTextStyle.themeBoldSixTextStyle(
                          fontSize: FontSize.sp_20)),
                  HorizontalSpacing(width: WidthDimensions.w_20),
                  GestureDetector(
                    onTap: () {
                      widget.onClose.call();
                      Navigator.of(context).pop();
                    },
                    child: Align(
                      alignment: Alignment.topRight,
                      child: SizedBox(
                        height: HeightDimensions.h_40,
                        width: HeightDimensions.h_50,
                        child: Image.asset(Images.closeIcon),
                      ),
                    ),
                  ),
                ],
              ),
              VerticalSpacing(height: HeightDimensions.h_10),
              ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.reason.length,
                  itemBuilder: (c, i) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = i;
                        });
                      },
                      child: OzContainer(
                        margin: EdgeInsets.only(bottom: HeightDimensions.h_8),
                        padding: EdgeInsets.only(
                            top: HeightDimensions.h_15,
                            bottom: HeightDimensions.h_15,
                            left: WidthDimensions.w_10),
                        decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(HeightDimensions.h_8),
                            color: AppColors.lightColor),
                        child: Row(
                          children: [
                            OzContainer(
                              height: HeightDimensions.h_15,
                              width: HeightDimensions.h_15,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                      HeightDimensions.h_5),
                                  border: Border.all(color: AppColors.appColor),
                                  color:
                                      AppColors.appColorLight.withOpacity(0.3)),
                              child: (selectedIndex == i)
                                  ? const Icon(
                                      Icons.check,
                                      size: 18,
                                      color: AppColors.appColor,
                                    )
                                  : const SizedBox.shrink(),
                            ),
                            HorizontalSpacing(width: WidthDimensions.w_10),
                            OZTextWidget(
                                title: widget.reason[i].reasonName ?? '',
                                style: AppTextStyle.themeBoldNormalTextStyle(
                                    fontSize: FontSize.sp_12))
                          ],
                        ),
                      ),
                    );
                  }),
              VerticalSpacing(height: HeightDimensions.h_20),
              Padding(
                padding: EdgeInsets.only(right: WidthDimensions.w_15),
                child: OzTextButton(
                  title: 'Submit',
                  margin: EdgeInsets.zero,
                  buttonColor: AppColors.appColor,
                  height: HeightDimensions.h_45,
                  onTap: () async {
                    if (selectedIndex != null) {
                      Get.back();

                      final reason =
                          widget.reason[selectedIndex ?? 0].reasonName ?? '';
                      widget.onSubmit.call(reason);
                    } else {
                      CommonAlert.showAlert(
                        context: context,
                        message: 'Please select any reason',
                      );
                    }
                  },
                ),
              ),
              VerticalSpacing(height: HeightDimensions.h_10)
            ],
          ),
        ),
      ),
    );
  }
}

class OzStaffImageDialog extends StatelessWidget {
  final String title;
  final double? fontSize;
  final String? buttonTitle;
  final bool doubleEnable;
  final String? logout;
  final String? cancel;
  final String? subtitle;
  final String? image;
  final bool isLogout;
  final void Function()? onPositiveTap;
  final void Function()? onNegativeTap;

  const OzStaffImageDialog({
    super.key,
    required this.title,
    this.fontSize,
    this.buttonTitle,
    this.doubleEnable = false,
    this.logout,
    this.cancel,
    this.subtitle,
    this.image,
    this.onPositiveTap,
    this.onNegativeTap,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.all(Radius.circular(HeightDimensions.h_15))),
        contentPadding: EdgeInsets.only(
            top: HeightDimensions.h_10,
            left: WidthDimensions.w_20,
            right: WidthDimensions.w_10,
            bottom: HeightDimensions.h_10),
        content: SizedBox(
          width: WidthDimensions.w_300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Align(
                  alignment: Alignment.topRight,
                  child: SizedBox(
                    height: HeightDimensions.h_50,
                    width: HeightDimensions.h_50,
                    child: Image.asset(Images.closeIcon),
                  ),
                ),
              ),
              Image.asset(
                image ?? Images.dailogNotification,
                scale: 4,
              ),
              VerticalSpacing(height: HeightDimensions.h_15),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(right: WidthDimensions.w_15),
                  child: OZTextWidget(
                      textAlign: TextAlign.center,
                      textOverflow: TextOverflow.visible,
                      title: title,
                      style: AppTextStyle.themeBoldSixTextStyle(
                          fontSize: fontSize ?? FontSize.sp_20)),
                ),
              ),
              VerticalSpacing(height: HeightDimensions.h_8),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(right: WidthDimensions.w_15),
                  child: OZTextWidget(
                      textAlign: TextAlign.center,
                      textOverflow: TextOverflow.visible,
                      title: subtitle ?? '',
                      style: AppTextStyle.normalLightTextStyle(
                          FontSize.sp_12, AppColors.black)),
                ),
              ),
              VerticalSpacing(height: HeightDimensions.h_25),
              doubleEnable
                  ? Padding(
                      padding: EdgeInsets.only(
                          left: WidthDimensions.w_15,
                          right: WidthDimensions.w_15),
                      child: Row(
                        children: [
                          Expanded(
                              child: OzTextButton(
                                  height: HeightDimensions.h_45,
                                  padding: EdgeInsets.zero,
                                  title: logout ?? "Yes",
                                  margin: EdgeInsets.zero,
                                  buttonColor: AppColors.appColor,
                                  fontSize: FontSize.sp_15,
                                  onTap: () {
                                    Get.back();
                                    if (onPositiveTap != null) {
                                      onPositiveTap!();
                                    }
                                  })),
                          HorizontalSpacing(width: WidthDimensions.w_10),
                          Expanded(
                              child: OzTextButton(
                                  height: HeightDimensions.h_45,
                                  borderColor:
                                      AppColors.appColor.withOpacity(0.3),
                                  textColor: AppColors.appColor,
                                  title: cancel ?? "No",
                                  margin: EdgeInsets.zero,
                                  buttonColor:
                                      AppColors.appColor.withOpacity(0.1),
                                  fontSize: FontSize.sp_15,
                                  onTap: () {
                                    Get.back();
                                    if (onNegativeTap != null) {
                                      onNegativeTap!();
                                    }

                                    // Get.toNamed(AppRoutes.attendancePunch);
                                  })),
                        ],
                      ),
                    )
                  : const SizedBox(),
              isLogout
                  ? const VerticalSpacing(height: 0)
                  : VerticalSpacing(height: HeightDimensions.h_15),
            ],
          ),
        ),
      ),
    );
  }
}
