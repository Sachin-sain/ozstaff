import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class ViewProfile extends StatelessWidget {
  const ViewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return  OZScaffold(
        safeArea: AppColors.white,
        bottom: false,
        appBar: PreferredSize(preferredSize: Size.fromHeight(HeightDimensions.h_60),
            child: Stack(
              children: [
                const OzAppBar(title: 'Profile Settings',backButton: true),
                Positioned(
                    top: HeightDimensions.h_13,
                    left: WidthDimensions.w_10,
                    child: GestureDetector(
                      onTap: ()=> Get.back(),
                      child: SizedBox(
                          height: HeightDimensions.h_28,
                          width: HeightDimensions.h_28,
                          child: Image.asset(Images.backIcon)),
                    )),
                Positioned(
                    top: HeightDimensions.h_18,
                    right: WidthDimensions.w_15,
                    child: GestureDetector(
                      onTap: ()=> Get.back(),
                      child: SizedBox(
                          height: HeightDimensions.h_15,
                          width: HeightDimensions.h_15,
                          child: Image.asset(Images.share)),
                    )),
              ],
            )),
        body: Padding(
          padding:  EdgeInsets.only(left: WidthDimensions.w_20,right: WidthDimensions.w_20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              VerticalSpacing(height: HeightDimensions.h_20),
              OzContainer(
                  height: HeightDimensions.h_120,
                  width: HeightDimensions.h_120,
                  decoration:  BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(fit: BoxFit.cover,image: NetworkImage(LocalStorage.getString(GetXStorageConstants.profilePic)))
                  ),
                  ),
              VerticalSpacing(height: HeightDimensions.h_5),
              OZTextWidget(title: LocalStorage.getString(GetXStorageConstants.userName), style: AppTextStyle.themeBoldTextStyle(fontSize: FontSize.sp_20)),
              OZTextWidget(title: LocalStorage.getString(GetXStorageConstants.email), style: AppTextStyle.normalTextStyle( FontSize.sp_12,AppColors.black)),
              VerticalSpacing(height: HeightDimensions.h_15),
              OzContainer(
                padding: EdgeInsets.only(left: WidthDimensions.w_15,right: WidthDimensions.w_15,top: HeightDimensions.h_12,bottom: HeightDimensions.h_12),
                decoration: BoxDecoration(
                    color: AppColors.appColor,
                    borderRadius: BorderRadius.circular(15)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        OZTextWidget(title: 'Date Of Birth', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_14, color: AppColors.white)),
                        OZTextWidget(title: '02-jun-1991', style: AppTextStyle.normalTextStyle(FontSize.sp_14, AppColors.white)),
                      ],
                    ),
                    OzContainer(
                      height: HeightDimensions.h_50,
                      width: 1,
                      decoration: const BoxDecoration(
                        color: AppColors.white
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        OZTextWidget(title: 'Gender', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_14, color: AppColors.white)),
                        OZTextWidget(title: 'Male', style: AppTextStyle.normalTextStyle(FontSize.sp_14, AppColors.white)),
                      ],
                    ),
                    OzContainer(
                      height: HeightDimensions.h_50,
                      width: 1,
                      decoration: const BoxDecoration(
                          color: AppColors.white
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        OZTextWidget(title: 'Nationality', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_14, color: AppColors.white)),
                        OZTextWidget(title: 'Australia', style: AppTextStyle.normalTextStyle(FontSize.sp_14, AppColors.white)),
                      ],
                    ),

                  ],
                ),
              ),
              VerticalSpacing(height: HeightDimensions.h_20),
              buildOzContainer(Images.call,'+1 256 558 2356'),
              VerticalSpacing(height: HeightDimensions.h_10),
              buildOzContainer(Images.account,'Accounting'),
              VerticalSpacing(height: HeightDimensions.h_10),
              buildOzContainer(Images.account,'Accounts Receivable / Credit Control'),
              VerticalSpacing(height: HeightDimensions.h_10),
              buildOzContainer(Images.location,'Port Melbourne, VIC 3207'),
              VerticalSpacing(height: HeightDimensions.h_8)
            ],
          ),
        ));
  }

  OzContainer buildOzContainer(String image,String label) {
    return OzContainer(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: AppColors.borderColorLight.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(10)
              ),
              padding: EdgeInsets.only(top: HeightDimensions.h_18,bottom: HeightDimensions.h_18,left: WidthDimensions.w_10,right: WidthDimensions.w_10),
              child: Row(
                children: [
                  SizedBox(
                      height: HeightDimensions.h_12,
                      width:HeightDimensions.h_12,
                      child: Image.asset(image)),
                  HorizontalSpacing(width: WidthDimensions.w_10),
                  OZTextWidget(title: label, style: AppTextStyle.normalTextStyle(FontSize.sp_13,AppColors.black)),
                ],
              ),
            );
  }
}
