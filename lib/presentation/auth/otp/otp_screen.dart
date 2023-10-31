import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/auth/otp/otp_controller.dart';
import 'package:ozstaff/utils/validators.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final OtpController otpController = Get.find<OtpController>();

  @override
  void initState() {
    if (otpController.focusNode.canRequestFocus) {
      otpController.focusNode.requestFocus();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      id: ControllerBuilders.otp,
      init: otpController,
      builder: (controller) {
        return OZScaffold(
            body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
                left: WidthDimensions.w_15, right: WidthDimensions.w_15),
            child: OzContainer(
              width: double.infinity,
              child: Form(
                key: controller.formKey,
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
                          width: HeightDimensions.h_200,
                          child: Image.asset(Images.otp)),
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            VerticalSpacing(height: HeightDimensions.h_10),
                            OZTextWidget(
                                title: 'Confirm OTP',
                                style: AppTextStyle.themeBoldNormalTextStyle(
                                  fontSize: FontSize.sp_24,
                                )),
                            VerticalSpacing(height: HeightDimensions.h_8),
                            OZTextWidget(
                                title:
                                    'Enter OTP we just sent to your phone number.',
                                style: AppTextStyle.normalTextStyle(
                                  FontSize.sp_14,
                                  Colors.black,
                                )),
                            VerticalSpacing(height: HeightDimensions.h_25),
                            PinCodeTextField(
                              focusNode: otpController.focusNode,
                              validator: Validator.otpValidate,
                              controller: controller.otpController,
                              hintCharacter: '_',
                              hintStyle:
                                  AppTextStyle.themeBoldNormalTextStyle(),
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              autoDisposeControllers: false,
                              errorTextSpace: 22,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              keyboardType: TextInputType.number,
                              autoFocus: false,
                              length: 6,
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
                                borderRadius: BorderRadius.circular(
                                    HeightDimensions.h_10),
                                fieldHeight: HeightDimensions.h_40,
                                fieldWidth: HeightDimensions.h_40,
                              ),
                              animationDuration:
                                  const Duration(milliseconds: 300),
                              enableActiveFill: true,
                              onCompleted: (v) {},
                              onChanged: (value) {},
                              appContext: context,
                            ),
                            VerticalSpacing(height: HeightDimensions.h_20),
                            OzTextButton(
                                loading: controller.buttonLoading,
                                title: 'Submit',
                                margin: EdgeInsets.zero,
                                onTap: () => controller.otp(context))
                          ])
                    ]),
              ),
            ),
          ),
        ));
      },
    );
  }
}
