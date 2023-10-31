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
import 'package:ozstaff/presentation/profile/profile_controller.dart';
import 'package:ozstaff/widgets/Oz_staff_dailog.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';
import 'package:ozstaff/widgets/switch.dart';
import 'package:share_plus/share_plus.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.find<ProfileController>();
    final controller = ValueNotifier<bool>(false);
    return GetBuilder(
      id: ControllerBuilders.logoutController,
      init: profileController,
      builder: (getController) {
        return OZScaffold(
            bottomNavigationBar: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: WidthDimensions.w_20,
                  vertical: HeightDimensions.h_25),
              child: OzTextButton(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return OzStaffDialog(
                          loading: getController.buttonLoading,
                          onTap: () {
                            getController.logout(context);
                          },
                          onTap2: () {
                            Navigator.pop(context);
                          },
                          title: 'Are you sure you want to logout ?',
                          fontSize: FontSize.sp_20,
                          doubleEnable: true,
                          cancel: 'Cancel',
                          logout: 'Logout',
                        );
                      });
                },
                title: "Logout",
                margin: EdgeInsets.zero,
                buttonColor: AppColors.appColor,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            safeArea: AppColors.white,
            bottom: false,
            appBar: PreferredSize(
                preferredSize: Size.fromHeight(HeightDimensions.h_60),
                child: Stack(
                  children: [
                    const OzAppBar(title: 'Profile Settings', backButton: true),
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
                    Positioned(
                        top: HeightDimensions.h_18,
                        right: WidthDimensions.w_15,
                        child: GestureDetector(
                          onTap: () {
                            Share.share(Constants.shareMessage);
                          },
                          child: SizedBox(
                              height: HeightDimensions.h_15,
                              width: HeightDimensions.h_15,
                              child: Image.asset(Images.share)),
                        )),
                  ],
                )),
            body: Padding(
              padding: EdgeInsets.only(
                  left: WidthDimensions.w_20, right: WidthDimensions.w_20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  VerticalSpacing(height: HeightDimensions.h_20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OzContainer(
                        height: HeightDimensions.h_90,
                        width: HeightDimensions.h_90,
                        decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(HeightDimensions.h_10),
                            image: DecorationImage(
                                fit: BoxFit.cover,
                                image: NetworkImage(LocalStorage.getString(
                                    GetXStorageConstants.profilePic)))),
                      ),
                      HorizontalSpacing(width: WidthDimensions.w_15),
                      Padding(
                        padding: EdgeInsets.only(top: HeightDimensions.h_10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            OZTextWidget(
                                title: LocalStorage.getString(
                                    GetXStorageConstants.userName),
                                style: AppTextStyle.themeBoldTextStyle(
                                    fontSize: FontSize.sp_20)),
                            OZTextWidget(
                                title: LocalStorage.getString(
                                    GetXStorageConstants.email),
                                style: AppTextStyle.normalTextStyle(
                                    FontSize.sp_12, AppColors.black)),
                            GestureDetector(
                              onTap: () => Get.toNamed(AppRoutes.viewProfile),
                              child: OzContainer(
                                margin:
                                    EdgeInsets.only(top: HeightDimensions.h_10),
                                padding: EdgeInsets.only(
                                    top: HeightDimensions.h_8,
                                    bottom: HeightDimensions.h_8,
                                    left: WidthDimensions.w_20,
                                    right: WidthDimensions.w_20),
                                decoration: BoxDecoration(
                                    color: AppColors.appColor,
                                    borderRadius: BorderRadius.circular(8)),
                                child: OZTextWidget(
                                    title: 'View Profile',
                                    style:
                                        AppTextStyle.themeBoldNormalTextStyle(
                                            fontSize: FontSize.sp_10,
                                            color: AppColors.white)),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  VerticalSpacing(height: HeightDimensions.h_30),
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
                        OzSwitch(
                          activeColor: AppColors.appColor,
                          controller: controller,
                          thumb: ValueListenableBuilder<bool>(
                            valueListenable: controller,
                            builder: (_, value, __) {
                              return value == true
                                  ? OzContainer(
                                      padding: const EdgeInsets.all(5),
                                      height: HeightDimensions.h_10,
                                      width: HeightDimensions.h_10,
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.white),
                                      child: Image.asset(Images.profile))
                                  : OzContainer(
                                      height: HeightDimensions.h_10,
                                      width: HeightDimensions.h_10,
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.white));
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerticalSpacing(height: HeightDimensions.h_20),
                  OZTextWidget(
                      title: 'General',
                      style: AppTextStyle.themeBoldNormalTextStyle(
                          fontSize: FontSize.sp_12)),
                  VerticalSpacing(height: HeightDimensions.h_10),
                  OzContainer(
                    decoration: BoxDecoration(
                        color: AppColors.borderColorLight.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(10)),
                    padding: EdgeInsets.only(
                        top: HeightDimensions.h_18,
                        bottom: HeightDimensions.h_18,
                        left: WidthDimensions.w_10,
                        right: WidthDimensions.w_10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OZTextWidget(
                            title: 'Report an Injury',
                            style: AppTextStyle.themeBoldNormalTextStyle(
                                fontSize: FontSize.sp_12)),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 18,
                        )
                      ],
                    ),
                  ),
                  VerticalSpacing(height: HeightDimensions.h_10),
                  GestureDetector(
                    onTap: () {
                      getController.onUrlLaunch(Constants.termsCondition);
                    },
                    child: OzContainer(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: AppColors.borderColorLight.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(10)),
                      padding: EdgeInsets.only(
                          top: HeightDimensions.h_18,
                          bottom: HeightDimensions.h_18,
                          left: WidthDimensions.w_10,
                          right: WidthDimensions.w_10),
                      child: OZTextWidget(
                          title: 'Terms & Conditions',
                          style: AppTextStyle.themeBoldNormalTextStyle(
                              fontSize: FontSize.sp_12)),
                    ),
                  ),
                  VerticalSpacing(height: HeightDimensions.h_10),
                  GestureDetector(
                    onTap: () {
                      getController.onUrlLaunch(Constants.privacyPolicy);
                    },
                    child: OzContainer(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: AppColors.borderColorLight.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(10)),
                      padding: EdgeInsets.only(
                          top: HeightDimensions.h_18,
                          bottom: HeightDimensions.h_18,
                          left: WidthDimensions.w_10,
                          right: WidthDimensions.w_10),
                      child: OZTextWidget(
                          title: 'Privacy Policy',
                          style: AppTextStyle.themeBoldNormalTextStyle(
                              fontSize: FontSize.sp_12)),
                    ),
                  ),
                  VerticalSpacing(height: HeightDimensions.h_20),
                  OZTextWidget(
                      title: 'Support',
                      style: AppTextStyle.themeBoldNormalTextStyle(
                          fontSize: FontSize.sp_12)),
                  VerticalSpacing(height: HeightDimensions.h_10),
                  OzContainer(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: AppColors.borderColorLight.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(10)),
                    padding: EdgeInsets.only(
                        top: HeightDimensions.h_18,
                        bottom: HeightDimensions.h_18,
                        left: WidthDimensions.w_10,
                        right: WidthDimensions.w_10),
                    child: OZTextWidget(
                        title: 'Help Desk',
                        style: AppTextStyle.themeBoldNormalTextStyle(
                            fontSize: FontSize.sp_12)),
                  ),
                  const Spacer(),
                  VerticalSpacing(height: HeightDimensions.h_8)
                ],
              ),
            ));
      },
    );
  }
}
