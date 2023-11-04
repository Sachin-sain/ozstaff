import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/presentation/profile/profile_controller.dart';
import 'package:ozstaff/widgets/Oz_staff_dailog.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';
import 'package:share_plus/share_plus.dart';

class ViewProfile extends StatefulWidget {
  const ViewProfile({super.key});

  @override
  State<ViewProfile> createState() => _ViewProfileState();
}

class _ViewProfileState extends State<ViewProfile> {
  final ProfileController profileController = Get.find<ProfileController>();

  @override
  void initState() {
    profileController.getProfile(context);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: profileController,
      id: ControllerBuilders.logoutController,
      builder: (controller) {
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
                          loading: controller.buttonLoading,
                          onTap: () {
                            controller.logout(context);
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
                    const OzAppBar(title: 'Profile', backButton: true),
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
            body: controller.isLoading
                ? const Center(
                    child: OZActivityIndicator(),
                  )
                : Padding(
                    padding: EdgeInsets.only(
                        left: WidthDimensions.w_20,
                        right: WidthDimensions.w_20),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          VerticalSpacing(height: HeightDimensions.h_20),
                          OzContainer(
                            height: HeightDimensions.h_120,
                            width: HeightDimensions.h_120,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: NetworkImage(LocalStorage.getString(
                                        GetXStorageConstants.profilePic)))),
                          ),
                          VerticalSpacing(height: HeightDimensions.h_5),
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
                          VerticalSpacing(height: HeightDimensions.h_15),
                          OzContainer(
                            padding: EdgeInsets.only(
                                left: WidthDimensions.w_15,
                                right: WidthDimensions.w_15,
                                top: HeightDimensions.h_12,
                                bottom: HeightDimensions.h_12),
                            decoration: BoxDecoration(
                                color: AppColors.appColor,
                                borderRadius: BorderRadius.circular(15)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    OZTextWidget(
                                        title: 'Date Of Birth',
                                        style: AppTextStyle
                                                .themeBoldNormalTextStyle(
                                                    fontSize: FontSize.sp_11,
                                                    color: AppColors.white)
                                            .copyWith(
                                                fontWeight: FontWeight.w600)),
                                    OZTextWidget(
                                        title: controller.profile?.dob ?? '',
                                        style: AppTextStyle.normalTextStyle(
                                                FontSize.sp_11, AppColors.white)
                                            .copyWith(
                                                fontWeight: FontWeight.w400)),
                                  ],
                                ),
                                OzContainer(
                                  height: HeightDimensions.h_50,
                                  width: 1,
                                  decoration: const BoxDecoration(
                                      color: AppColors.white),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    OZTextWidget(
                                        title: 'Gender',
                                        style: AppTextStyle
                                                .themeBoldNormalTextStyle(
                                                    fontSize: FontSize.sp_11,
                                                    color: AppColors.white)
                                            .copyWith(
                                                fontWeight: FontWeight.w600)),
                                    OZTextWidget(
                                        title: 'Male',
                                        style: AppTextStyle.normalTextStyle(
                                                FontSize.sp_11, AppColors.white)
                                            .copyWith(
                                                fontWeight: FontWeight.w400)),
                                  ],
                                ),
                                OzContainer(
                                  height: HeightDimensions.h_50,
                                  width: 1,
                                  decoration: const BoxDecoration(
                                      color: AppColors.white),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    OZTextWidget(
                                        title: 'Nationality',
                                        style: AppTextStyle
                                                .themeBoldNormalTextStyle(
                                                    fontSize: FontSize.sp_11,
                                                    color: AppColors.white)
                                            .copyWith(
                                                fontWeight: FontWeight.w600)),
                                    OZTextWidget(
                                        title:
                                            controller.profile?.nationality ??
                                                '',
                                        style: AppTextStyle.normalTextStyle(
                                                FontSize.sp_11, AppColors.white)
                                            .copyWith(
                                                fontWeight: FontWeight.w400)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          VerticalSpacing(height: HeightDimensions.h_20),
                          buildOzContainer(
                              Images.call, controller.profile?.phone ?? ''),
                          VerticalSpacing(height: HeightDimensions.h_10),
                          buildOzContainer(Images.account, 'Accounting'),
                          VerticalSpacing(height: HeightDimensions.h_10),
                          buildOzContainer(Images.account,
                              'Accounts Receivable / Credit Control'),
                          VerticalSpacing(height: HeightDimensions.h_10),
                          buildOzContainer(Images.location,
                              controller.profile?.suburb ?? ''),
                          VerticalSpacing(height: HeightDimensions.h_100)
                        ],
                      ),
                    ),
                  ));
      },
    );
  }

  OzContainer buildOzContainer(String image, String label) {
    return OzContainer(
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColors.borderColorLight.withOpacity(0.6),
          borderRadius: BorderRadius.circular(10)),
      padding: EdgeInsets.only(
          top: HeightDimensions.h_18,
          bottom: HeightDimensions.h_18,
          left: WidthDimensions.w_10,
          right: WidthDimensions.w_10),
      child: Row(
        children: [
          SizedBox(
              height: HeightDimensions.h_12,
              width: HeightDimensions.h_12,
              child: Image.asset(image)),
          HorizontalSpacing(width: WidthDimensions.w_10),
          OZTextWidget(
              title: label,
              style: AppTextStyle.normalTextStyle(
                  FontSize.sp_11, AppColors.black)),
        ],
      ),
    );
  }
}
