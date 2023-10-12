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
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  OZScaffold(
        body: SingleChildScrollView(
          child: Padding(
      padding:  EdgeInsets.only(left: WidthDimensions.w_15,right: WidthDimensions.w_15),
      child: OzContainer(
          width: double.infinity,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                VerticalSpacing(height: HeightDimensions.h_15),
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: SizedBox(
                        height: HeightDimensions.h_25,
                        width: HeightDimensions.h_25,
                        child: Image.asset(Images.arrowBack)),
                  ),
                ),
                VerticalSpacing(height: HeightDimensions.h_50),
                SizedBox(
                    width:HeightDimensions.h_200,child: Image.asset(Images.otp)),
                Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      VerticalSpacing(height: HeightDimensions.h_10),
                      OZTextWidget(title: 'Confirm OTP', style: AppTextStyle.themeBoldNormalTextStyle(
                        fontSize: FontSize.sp_24,
                      )),
                      VerticalSpacing(height: HeightDimensions.h_8),
                      OZTextWidget(title: 'Enter OTP we just sent to your phone number.', style: AppTextStyle.normalTextStyle(
                        FontSize.sp_14,Colors.black
                        ,
                      )),
                      VerticalSpacing(height: HeightDimensions.h_25),
                      Padding(
                        padding: const EdgeInsets.only(left: 20.0,right: 20),
                        child: PinCodeTextField(
                          hintCharacter: '_',
                          hintStyle: AppTextStyle.themeBoldNormalTextStyle(),
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          autoDisposeControllers: false,
                          errorTextSpace: 22,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          keyboardType: TextInputType.number,
                          autoFocus: false,
                          length: 4,
                          obscureText: false,
                          animationType: AnimationType.fade,
                          pinTheme: PinTheme(
                            borderWidth: 0.2,
                            selectedColor: AppColors.borderColor,
                            selectedFillColor: AppColors.scaffold,
                            inactiveColor: AppColors.borderColor,
                            activeColor: AppColors.borderColor,
                            activeFillColor: AppColors.scaffold,
                            inactiveFillColor: AppColors.scaffold,
                            shape: PinCodeFieldShape.box,
                            borderRadius: BorderRadius.circular(20),
                            fieldHeight: HeightDimensions.h_50,
                            fieldWidth: HeightDimensions.h_50,
                          ),
                          animationDuration: const Duration(milliseconds: 300),
                          enableActiveFill: true,
                          onCompleted: (v) {},
                          onChanged: (value) {},
                          appContext: context,
                        ),
                      ),
                      VerticalSpacing(height: HeightDimensions.h_20),
                       OzTextButton(title: 'Submit',margin: EdgeInsets.zero,onTap: ()=> Get.toNamed(AppRoutes.dashBoard))
                    ]
                )
              ]),
      ),
    ),
        ));
  }
}
