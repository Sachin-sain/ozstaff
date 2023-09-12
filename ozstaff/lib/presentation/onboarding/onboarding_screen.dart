import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/widgets/onboarding/flutter_onboarding_slider.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return OZScaffold(
        body: OnBoardingSlider(
          addButton: true,
          skipTextButton: OzContainer(
            padding: EdgeInsets.only(left: WidthDimensions.w_10,right: WidthDimensions.w_10,top: HeightDimensions.h_3,bottom: HeightDimensions.h_5),
            decoration: BoxDecoration(
              color: AppColors.appColor,
              borderRadius: BorderRadius.circular(20)
            ),
            child: OZTextWidget(title: 'Skip', style: AppTextStyle.normalTextStyle(FontSize.sp_14, AppColors.white),),
          ),
          centerBackground: true,
            controllerColor: AppColors.appColor,
            hasFloatingButton: true,
            onFinish: () {
            Get.toNamed(AppRoutes.login);
            },
            hasSkip: true,
            indicatorAbove: true,
            totalPage: 5,
            headerBackgroundColor: AppColors.transParent,
            background: [
              Image.asset(Images.onBoarding1),
              Image.asset(Images.onBoarding2),
              Image.asset(Images.onBoarding3),
              Image.asset(Images.onBoarding4),
              Image.asset(Images.onBoarding5),
            ],
            speed: 1,
            pageBodies: [
               OzContainer(
                 margin: EdgeInsets.only(top: HeightDimensions.h_20),
                child: Column(
                  children: <Widget>[
                   OZTextWidget(title: 'Communication', style: AppTextStyle.themeBoldNormalTextStyle(
                     fontSize: FontSize.sp_26,color: AppColors.appColor
                   )),
                    VerticalSpacing(height: HeightDimensions.h_10),
                    OZTextWidget(textAlign: TextAlign.center,title: 'Lorem Ipsum is simply printing and\ntypesetting industry.', style: AppTextStyle.normalTextStyle(
                         FontSize.sp_16,AppColors.appColor
                    )),
                  ],
                ),
              ),
              OzContainer(
                margin: EdgeInsets.only(top: HeightDimensions.h_20),
                child: Column(
                  children: <Widget>[
                    OZTextWidget(title: 'Shifts', style: AppTextStyle.themeBoldNormalTextStyle(
                        fontSize: FontSize.sp_26,color: AppColors.appColor
                    )),
                    VerticalSpacing(height: HeightDimensions.h_10),
                    OZTextWidget(textAlign: TextAlign.center,title: 'Lorem Ipsum is simply printing and\ntypesetting industry.', style: AppTextStyle.normalTextStyle(
                        FontSize.sp_16,AppColors.appColor
                    )),
                  ],
                ),
              ),
              OzContainer(
                margin: EdgeInsets.only(top: HeightDimensions.h_20),
                child: Column(
                  children: <Widget>[
                    OZTextWidget(title: 'Job Board', style: AppTextStyle.themeBoldNormalTextStyle(
                        fontSize: FontSize.sp_26,color: AppColors.appColor
                    )),
                    VerticalSpacing(height: HeightDimensions.h_10),
                    OZTextWidget(textAlign: TextAlign.center,title: 'Lorem Ipsum is simply printing and\ntypesetting industry.', style: AppTextStyle.normalTextStyle(
                        FontSize.sp_16,AppColors.appColor
                    )),
                  ],
                ),
              ),
              OzContainer(
                margin: EdgeInsets.only(top: HeightDimensions.h_20),
                child: Column(
                  children: <Widget>[
                    OZTextWidget(title: 'Location', style: AppTextStyle.themeBoldNormalTextStyle(
                        fontSize: FontSize.sp_26,color: AppColors.appColor
                    )),
                    VerticalSpacing(height: HeightDimensions.h_10),
                    OZTextWidget(textAlign: TextAlign.center,title: 'Lorem Ipsum is simply printing and\ntypesetting industry.', style: AppTextStyle.normalTextStyle(
                        FontSize.sp_16,AppColors.appColor
                    )),
                  ],
                ),
              ),
              OzContainer(
                margin: EdgeInsets.only(top: HeightDimensions.h_20),
                child: Column(
                  children: <Widget>[
                    OZTextWidget(title: 'Clock In / Clock Out', style: AppTextStyle.themeBoldNormalTextStyle(
                        fontSize: FontSize.sp_26,color: AppColors.appColor
                    )),
                    VerticalSpacing(height: HeightDimensions.h_10),
                    OZTextWidget(textAlign: TextAlign.center,title: 'Lorem Ipsum is simply printing and\ntypesetting industry.', style: AppTextStyle.normalTextStyle(
                        FontSize.sp_16,AppColors.appColor
                    )),
                  ],
                ),
              ),
            ]));
  }
}
