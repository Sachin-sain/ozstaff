import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';
import 'package:ozstaff/widgets/switch.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ValueNotifier<bool>(false);
    return OZScaffold(
        body: SingleChildScrollView(
          child: Padding(
      padding: EdgeInsets.only(
            left: WidthDimensions.w_20, right: WidthDimensions.w_20),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          VerticalSpacing(height: HeightDimensions.h_10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  GestureDetector(
                    // onTap: ()=> Get.toNamed(AppRoutes.profile),
                    child: OzContainer(
                      height: HeightDimensions.h_50,
                      width: HeightDimensions.h_50,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(image: AssetImage(Images.avatar))
                      ),
                    ),
                  ),
                  HorizontalSpacing(width: WidthDimensions.w_20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OZTextWidget(title: 'Good Morning', style: AppTextStyle.normalTextStyle(FontSize.sp_12, AppColors.black)),
                      OZTextWidget(title: 'Allie Grater', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_26, color: AppColors.black)),
                    ],
                  )
                ],
              ),
              GestureDetector(
                // onTap: ()=> Get.toNamed(AppRoutes.notification),
                child: SizedBox(
                  height: HeightDimensions.h_20,
                  width: HeightDimensions.h_20,
                  child: Image.asset(Images.notification),
                ),
              )
            ],
          ),
          VerticalSpacing(height: HeightDimensions.h_20),
          OzContainer(
            padding: EdgeInsets.only(left: WidthDimensions.w_15,right: WidthDimensions.w_15,top: HeightDimensions.h_15,bottom: HeightDimensions.h_15),
            decoration: BoxDecoration(
              color: AppColors.blackButton,
              borderRadius: BorderRadius.circular(15)
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OZTextWidget(title: 'Availability', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_16, color: AppColors.white)),
                OzSwitch(
                  activeColor: AppColors.appColor,
                  controller: controller,
                  thumb: ValueListenableBuilder<bool>(
                    valueListenable: controller,
                    builder: (_, value, __) {
                      return value == true ? OzContainer(
                        padding: const EdgeInsets.all(5),
                          height: HeightDimensions.h_10,
                          width: HeightDimensions.h_10,
                          decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.white
                          ),
                      child: Image.asset(Images.profile)) : OzContainer(height: HeightDimensions.h_10,
                      width: HeightDimensions.h_10,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.white
                      ));
                    },
                  ),
                ),
              ],
            ),
          ),
          VerticalSpacing(height: HeightDimensions.h_15),
          OzContainer(
            padding: EdgeInsets.only(left: WidthDimensions.w_15,right: WidthDimensions.w_15,top: HeightDimensions.h_15,bottom: HeightDimensions.h_15),
            decoration: BoxDecoration(
                color: AppColors.appColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColors.appColor)
            ),
            child: Row(
              children: [
                SizedBox(
                    width: WidthDimensions.w_100,child: Image.asset(Images.clock)),
                HorizontalSpacing(width: WidthDimensions.w_20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OZTextWidget(title: 'You have shift allocated\nplease view the details\nto accept it.', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_13, color: AppColors.black)),
                    OzContainer(
                      margin: EdgeInsets.only(top: HeightDimensions.h_10),
                      padding: EdgeInsets.only(top: HeightDimensions.h_6,bottom: HeightDimensions.h_6,
                      left: WidthDimensions.w_20,right: WidthDimensions.w_20),
                      decoration: BoxDecoration(
                        color: AppColors.appColor,
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: OZTextWidget(title: 'View', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_13, color: AppColors.white)),
                    )
                  ],
                ),
              ],
            ),
          ),
          VerticalSpacing(height: HeightDimensions.h_20),
          OZTextWidget(title: 'Jobs you may like', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_15, color: AppColors.black)),
            VerticalSpacing(height: HeightDimensions.h_15),
            ListView.builder(
              itemCount: 5,
              physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,itemBuilder: (c,i) {
              return OzContainer(
                margin: EdgeInsets.only(bottom: HeightDimensions.h_10),
              width: double.infinity,
              padding: EdgeInsets.only(left: WidthDimensions.w_15,right: WidthDimensions.w_12,top: HeightDimensions.h_15,bottom: HeightDimensions.h_15),
              decoration: BoxDecoration(
                  color: AppColors.borderColorLight,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.lightGrey)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  OZTextWidget(title: 'Store Person', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_26, color: AppColors.black)),
                  VerticalSpacing(height: HeightDimensions.h_6),
                  OZTextWidget(title: 'Hiring Store person for Day shifts!!! It is an\nongoing role, Mon-Fri.', style: AppTextStyle.normalTextStyle(FontSize.sp_14,AppColors.black)),
                  VerticalSpacing(height: HeightDimensions.h_15),
                  Row(
                    children: [
                      SizedBox(
                          height: HeightDimensions.h_15,
                          width: HeightDimensions.h_15,
                          child: Image.asset(Images.calender)),
                      HorizontalSpacing(width: WidthDimensions.w_5),
                      OZTextWidget(title: '27 Nov', style: AppTextStyle.normalTextStyle(FontSize.sp_12,AppColors.black)),
                      HorizontalSpacing(width: WidthDimensions.w_10),
                      OzContainer(
                        height: HeightDimensions.h_10,
                        width: 1,
                        decoration: BoxDecoration(
                            color: AppColors.black.withOpacity(0.3)
                        ),
                      ),
                      HorizontalSpacing(width: WidthDimensions.w_10),
                      SizedBox(
                          height: HeightDimensions.h_15,
                          width: HeightDimensions.h_15,
                          child: Image.asset(Images.watch)),
                      HorizontalSpacing(width: WidthDimensions.w_5),
                      OZTextWidget(title: 'Casual', style: AppTextStyle.normalTextStyle(FontSize.sp_12,AppColors.black)),
                      HorizontalSpacing(width: WidthDimensions.w_10),
                      OzContainer(
                        height: HeightDimensions.h_10,
                        width: 1,
                        decoration: BoxDecoration(
                            color: AppColors.black.withOpacity(0.3)
                        ),
                      ),
                      HorizontalSpacing(width: WidthDimensions.w_10),
                      SizedBox(
                          height: HeightDimensions.h_15,
                          width: HeightDimensions.h_15,
                          child: Image.asset(Images.location)),
                      HorizontalSpacing(width: WidthDimensions.w_5),
                      OZTextWidget(title: 'Port Melbourne', style: AppTextStyle.normalTextStyle(FontSize.sp_12,AppColors.black)),
                    ],
                  ),
                  VerticalSpacing(height: HeightDimensions.h_15),
                  Row(
                    children: [
                      OZTextWidget(title: '\$24-\$26/hr', style: AppTextStyle.themeBoldNormalTextStyle(fontSize:FontSize.sp_26,color:AppColors.black)),
                      HorizontalSpacing(width: WidthDimensions.w_15),
                      Padding(
                        padding:  EdgeInsets.only(top: HeightDimensions.h_6),
                        child: OZTextWidget(title: 'For 2 Months', style: AppTextStyle.normalTextStyle(FontSize.sp_12,AppColors.appColor)),
                      ),
                    ],
                  ),
                  VerticalSpacing(height: HeightDimensions.h_8),
                ],
              ),
            );
            })
          ],
            ),
          ),
        ));
  }
}
