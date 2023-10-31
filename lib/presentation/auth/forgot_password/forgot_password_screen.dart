import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/auth/forgot_password/forgot_controller.dart';
import 'package:ozstaff/utils/validators.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_textFormField.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final ForgotPasswordController forgotPasswordController =
        Get.find<ForgotPasswordController>();
    return GetBuilder(
      init: forgotPasswordController,
      id: ControllerBuilders.forgotPassword,
      builder: (controller) {
        return OZScaffold(
            body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
                left: WidthDimensions.w_15, right: WidthDimensions.w_15),
            child: OzContainer(
              width: double.infinity,
              height: MediaQuery.of(context).size.height,
              child: Form(
                key: controller.formKey,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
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
                          child: Image.asset(Images.ozStaff)),
                      VerticalSpacing(height: HeightDimensions.h_90),
                      Expanded(
                        child: OzContainer(
                          padding: EdgeInsets.only(
                              left: WidthDimensions.w_20,
                              right: WidthDimensions.w_20),
                          height: double.infinity,
                          width: double.infinity,
                          decoration: const BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(30),
                                  topRight: Radius.circular(30))),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                VerticalSpacing(height: HeightDimensions.h_10),
                                Align(
                                  alignment: Alignment.center,
                                  child: OzContainer(
                                    height: 4,
                                    width: WidthDimensions.w_80,
                                    decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(2)),
                                  ),
                                ),
                                VerticalSpacing(height: HeightDimensions.h_30),
                                OZTextWidget(
                                    title: 'Forgot Password',
                                    style:
                                        AppTextStyle.themeBoldNormalTextStyle(
                                      fontSize: FontSize.sp_24,
                                    )),
                                VerticalSpacing(height: HeightDimensions.h_8),
                                OZTextWidget(
                                  title:
                                      'Please use your registered Email or mobile\nnumber for login.',
                                  style: AppTextStyle.normalTextStyle(
                                      FontSize.sp_12, Colors.black),
                                  maxLines: 5,
                                ),
                                VerticalSpacing(height: HeightDimensions.h_25),
                                OzTextField(
                                    style: AppTextStyle.normalTextStyle(
                                        FontSize.sp_12, Colors.black),
                                    controller: controller.emailController,
                                    validator: Validator.emailValidate,
                                    label: "Email",
                                    prefixIcon: Image.asset(Images.emailIcon,
                                        scale: 2.5)),
                                VerticalSpacing(height: HeightDimensions.h_30),
                                OzTextButton(
                                  title: 'Submit',
                                  margin: EdgeInsets.zero,
                                  onTap: () {
                                    controller.forgotPassword(context);
                                  },
                                  loading: controller.buttonLoading,
                                ),
                              ]),
                        ),
                      )
                    ]),
              ),
            ),
          ),
        ));
      },
    );
  }
}
