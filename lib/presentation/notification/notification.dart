import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class Notification extends StatelessWidget {
  const Notification({super.key});

  @override
  Widget build(BuildContext context) {
    return  OZScaffold(
      safeArea: AppColors.white,
      appBar: PreferredSize(preferredSize: Size.fromHeight(HeightDimensions.h_60),
          child: Stack(
            children: [
              const OzAppBar(title: 'Notification',backButton: true),
              Positioned(
                top: HeightDimensions.h_13,
                  left: WidthDimensions.w_10,
                  child: GestureDetector(
                    onTap: ()=> Get.back(),
                    child: SizedBox(
                height: HeightDimensions.h_28,
                    width: HeightDimensions.h_28,
                    child: Image.asset(Images.backIcon)),
                  ))
            ],
          )),
        body: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.only(left: WidthDimensions.w_20,right: WidthDimensions.w_20),
            child: Column(
              children: [
                VerticalSpacing(height: HeightDimensions.h_20),
                OzContainer(
                  padding: EdgeInsets.only(top: HeightDimensions.h_12,bottom: HeightDimensions.h_12,left: WidthDimensions.w_10,right: WidthDimensions.w_10),
                  decoration: BoxDecoration(
                    color: AppColors.borderColorLight.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(15)
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        height: HeightDimensions.h_35,
                          width: HeightDimensions.h_35,
                          child: Image.asset(Images.person)),
                      HorizontalSpacing(width: WidthDimensions.w_15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          OZTextWidget(title: 'New Job Available', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_12)),
                          OZTextWidget(title: 'Just now', style: AppTextStyle.normalTextStyle( FontSize.sp_10,AppColors.blackLight))
                        ],
                      ),
                    ],
                  ),
                ),
                VerticalSpacing(height: HeightDimensions.h_10),
                OzContainer(
                  padding: EdgeInsets.only(top: HeightDimensions.h_12,bottom: HeightDimensions.h_12,left: WidthDimensions.w_10,right: WidthDimensions.w_10),
                  decoration: BoxDecoration(
                      color: AppColors.borderColorLight.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(15)
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(
                              height: HeightDimensions.h_35,
                              width: HeightDimensions.h_35,
                              child: Image.asset(Images.person1)),
                          HorizontalSpacing(width: WidthDimensions.w_15),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              OZTextWidget(title: 'It is a long established fact reader', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_12)),
                              OZTextWidget(title: '5m ago', style: AppTextStyle.normalTextStyle( FontSize.sp_10,AppColors.blackLight))
                            ],
                          ),
                        ],
                      ),
                      VerticalSpacing(height: HeightDimensions.h_15),
                      Image.asset(Images.work)
                    ],
                  ),
                ),
                VerticalSpacing(height: HeightDimensions.h_10),
                OzContainer(
                  padding: EdgeInsets.only(top: HeightDimensions.h_12,bottom: HeightDimensions.h_12,left: WidthDimensions.w_10,right: WidthDimensions.w_10),
                  decoration: BoxDecoration(
                      color: AppColors.borderColorLight.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(15)
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                          height: HeightDimensions.h_35,
                          width: HeightDimensions.h_35,
                          child: Image.asset(Images.person2)),
                      HorizontalSpacing(width: WidthDimensions.w_15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          OZTextWidget(title: 'New Job Available In your area', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_12)),
                          OZTextWidget(title: '25m ago', style: AppTextStyle.normalTextStyle( FontSize.sp_10,AppColors.blackLight))
                        ],
                      ),
                    ],
                  ),
                ),
                VerticalSpacing(height: HeightDimensions.h_10),
                OzContainer(
                  padding: EdgeInsets.only(top: HeightDimensions.h_12,bottom: HeightDimensions.h_12,left: WidthDimensions.w_10,right: WidthDimensions.w_10),
                  decoration: BoxDecoration(
                      color: AppColors.borderColorLight.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(15)
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(
                              height: HeightDimensions.h_35,
                              width: HeightDimensions.h_35,
                              child: Image.asset(Images.person3)),
                          HorizontalSpacing(width: WidthDimensions.w_15),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              OZTextWidget(title: 'It is a long established fact reader', style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_12)),
                              OZTextWidget(title: '5m ago', style: AppTextStyle.normalTextStyle( FontSize.sp_10,AppColors.blackLight))
                            ],
                          ),
                        ],
                      ),
                      VerticalSpacing(height: HeightDimensions.h_15),
                      Stack(
                        children: [
                          Image.asset(Images.work2),
                          Padding(
                            padding:  EdgeInsets.only(top: HeightDimensions.h_40),
                            child: Align(
                              alignment: Alignment.center,
                              child: SizedBox(
                                height: HeightDimensions.h_40,
                                  width: HeightDimensions.h_40,
                                  child: Image.asset(Images.play)),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
