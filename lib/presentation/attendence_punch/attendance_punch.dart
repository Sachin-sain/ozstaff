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

class AttendancePunch extends StatelessWidget {
  const AttendancePunch({super.key});

  @override
  Widget build(BuildContext context) {
    return  OZScaffold(
      safeArea: AppColors.white,
      bottomNavigationBar: Padding(
        padding:  EdgeInsets.symmetric(horizontal: WidthDimensions.w_15,vertical: HeightDimensions.h_15),
        child: OzTextButton(title: "Clock In",margin: EdgeInsets.zero,buttonColor: AppColors.appColor,fontSize: FontSize.sp_22,onTap: (){}),
      ),
      appBar: PreferredSize(preferredSize: Size.fromHeight(HeightDimensions.h_50), child: Stack(
        children: [
          const OzAppBar(title: 'Attendance Punch',backButton: true),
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
        body: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              VerticalSpacing(height: HeightDimensions.h_20),
              OzContainer(
                height: HeightDimensions.h_100,
                width: HeightDimensions.h_100,
                decoration: const BoxDecoration(
                  image: DecorationImage(image: AssetImage(Images.person))
                ),
              ),
              VerticalSpacing(height: HeightDimensions.h_8),
              OZTextWidget(title: 'Mon 25,2023 | 09:00 AM',style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_12)),
              VerticalSpacing(height: HeightDimensions.h_20),
              SizedBox(
                height: HeightDimensions.h_300,
                  child: Image.asset(Images.map)),
            ],
          ),
        ));
  }
}
