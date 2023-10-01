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
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class FacePunch extends StatelessWidget {
  const FacePunch({super.key});

  @override
  Widget build(BuildContext context) {
    return  OZScaffold(
      bottomNavigationBar: Padding(
        padding:  EdgeInsets.symmetric(horizontal: WidthDimensions.w_15,vertical: HeightDimensions.h_15),
        child: OzTextButton(title: "Capture Image",margin: EdgeInsets.zero,buttonColor: AppColors.appColor,fontSize: FontSize.sp_22,onTap: (){}),
      ),
      appBar: PreferredSize(preferredSize: Size.fromHeight(HeightDimensions.h_50), child: Stack(
        children: [
          const OzAppBar(title: 'Face Punch',backButton: true),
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
        ],
      )),
        body: Padding(
          padding:  EdgeInsets.only(left: WidthDimensions.w_20,right: WidthDimensions.w_20),
          child: Column(
            children: [
              VerticalSpacing(height: HeightDimensions.h_10),
            OzContainer(
                      padding: EdgeInsets.only(top: HeightDimensions.h_5,bottom: HeightDimensions.h_10,left: WidthDimensions.w_15,right: WidthDimensions.w_15),
                      margin: EdgeInsets.only(top: HeightDimensions.h_15),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey.withOpacity(0.6),
                        border: Border.all(
                          color: AppColors.borderColor,
                        ),
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          OZTextWidget(title: 'Mon, 19 Jul', style: AppTextStyle.themeBoldNormalTextStyle(
                            fontSize: FontSize.sp_24,
                          )),
                          VerticalSpacing(height: HeightDimensions.h_10),
                          Row(
                            children: [
                              SizedBox(
                                  height: HeightDimensions.h_15,
                                  width: HeightDimensions.h_15,
                                  child: Image.asset(Images.watch)),
                              HorizontalSpacing(width: WidthDimensions.w_5),
                              OZTextWidget(title: '09:00 AM to 06:00 PM', style: AppTextStyle.normalTextStyle(FontSize.sp_12,AppColors.black)),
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
                        ],
                      ),
                    ),
              VerticalSpacing(height: HeightDimensions.h_40),
              Padding(
                padding:  EdgeInsets.only(left: WidthDimensions.w_10,right: WidthDimensions.w_10),
                child: Stack(
                  children: [
                    Image.asset(Images.frame),
                    Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding:  EdgeInsets.only(top: HeightDimensions.h_30),
                        child: Image.asset(Images.circle,scale: 3.5),
                      ),
                    ),
                    Positioned(
                      top: HeightDimensions.h_60,
                        left: WidthDimensions.w_70,
                        child: Image.asset(Images.personIcon,scale: 3.5)),
                  ],
                ),
              )
            ],
          ),
        )
    );
  }
}

