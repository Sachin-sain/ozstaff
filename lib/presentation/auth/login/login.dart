import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/presentation/auth/login/login_controller.dart';
import 'package:ozstaff/utils/firebase_notifications.dart';
import 'package:ozstaff/utils/validators.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_textFormField.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final LoginController loginController = Get.find<LoginController>();
  final FirebaseMessagingService fcm = Get.put(FirebaseMessagingService());

  GlobalKey globalKey = GlobalKey();

  @override
  void initState() {
    if (LocalStorage.getBool(GetXStorageConstants.isRemember) == true) {
      loginController.emailTextController.text =
          LocalStorage.getString(GetXStorageConstants.userEmail);
      loginController.passwordTextController.text =
          LocalStorage.getString(GetXStorageConstants.userPassword);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: loginController,
      id: ControllerBuilders.loginController,
      builder: (controller) {
        return OZScaffold(
            bottom: false,
            body: SafeArea(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.only(
                      left: WidthDimensions.w_15, right: WidthDimensions.w_15),
                  child: OzContainer(
                    // height: MediaQuery.of(context).size.height,
                    width: double.infinity,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          VerticalSpacing(height: HeightDimensions.h_60),
                          SizedBox(
                              width: HeightDimensions.h_200,
                              child: Image.asset(Images.ozStaff)),
                          VerticalSpacing(height: HeightDimensions.h_60),
                          OzContainer(
                            padding: EdgeInsets.only(
                                left: WidthDimensions.w_20,
                                right: WidthDimensions.w_20),
                            width: double.infinity,
                            decoration: const BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(30),
                                    topRight: Radius.circular(30))),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  VerticalSpacing(
                                      height: HeightDimensions.h_16),
                                  Align(
                                    alignment: Alignment.center,
                                    child: OzContainer(
                                      height: 4,
                                      width: WidthDimensions.w_80,
                                      decoration: BoxDecoration(
                                          color: AppColors.blackButton,
                                          borderRadius:
                                              BorderRadius.circular(2)),
                                    ),
                                  ),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_30),
                                  OZTextWidget(
                                      title: 'Login to continue',
                                      style:
                                          AppTextStyle.themeBoldNormalTextStyle(
                                              fontSize: FontSize.sp_24,
                                              color: AppColors.blackButton)),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_15),
                                  OzContainer(
                                    padding: EdgeInsets.only(
                                        left: WidthDimensions.w_6,
                                        right: WidthDimensions.w_6,
                                        top: HeightDimensions.h_6,
                                        bottom: HeightDimensions.h_6),
                                    decoration: BoxDecoration(
                                        color: AppColors.grayishBackground,
                                        borderRadius: BorderRadius.circular(8)),
                                    width: double.infinity,
                                    height: HeightDimensions.h_50,
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: GestureDetector(
                                          onTap: () {
                                            controller.onEmail();
                                          },
                                          child: OzContainer(
                                            height: HeightDimensions.h_45,
                                            decoration: BoxDecoration(
                                                color: controller.email
                                                    ? AppColors.appColor
                                                    : Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Center(
                                              child: controller.email
                                                  ? Row(
                                                      children: [
                                                        HorizontalSpacing(
                                                            width:
                                                                WidthDimensions
                                                                    .w_5),
                                                        OzContainer(
                                                            padding: EdgeInsets.all(
                                                                HeightDimensions
                                                                    .h_5),
                                                            height:
                                                                HeightDimensions
                                                                    .h_30,
                                                            width:
                                                                HeightDimensions
                                                                    .h_30,
                                                            decoration: const BoxDecoration(
                                                                color: AppColors
                                                                    .yellow,
                                                                shape: BoxShape
                                                                    .circle),
                                                            child: Image.asset(
                                                                Images.email,
                                                                scale: 3.5)),
                                                        HorizontalSpacing(
                                                            width:
                                                                WidthDimensions
                                                                    .w_10),
                                                        OZTextWidget(
                                                          title: 'Email',
                                                          style: AppTextStyle
                                                              .themeBoldNormalTextStyle(
                                                                  fontSize:
                                                                      FontSize
                                                                          .sp_14,
                                                                  color: controller.email
                                                                      ? AppColors
                                                                          .white
                                                                      : Colors
                                                                          .black),
                                                        ),
                                                      ],
                                                    )
                                                  : OZTextWidget(
                                                      title: 'Email',
                                                      style: AppTextStyle
                                                          .themeBoldNormalTextStyle(
                                                              fontSize: FontSize
                                                                  .sp_14,
                                                              color: controller
                                                                      .email
                                                                  ? AppColors
                                                                      .white
                                                                  : Colors
                                                                      .black),
                                                    ),
                                            ),
                                          ),
                                        )),
                                        Expanded(
                                            child: GestureDetector(
                                          onTap: () {
                                            controller.onPhone();
                                          },
                                          child: OzContainer(
                                            height: HeightDimensions.h_45,
                                            decoration: BoxDecoration(
                                                color: controller.phone
                                                    ? AppColors.appColor
                                                    : Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Center(
                                              child: controller.phone
                                                  ? Row(
                                                      children: [
                                                        HorizontalSpacing(
                                                            width:
                                                                WidthDimensions
                                                                    .w_5),
                                                        OzContainer(
                                                            padding: EdgeInsets.all(
                                                                HeightDimensions
                                                                    .h_5),
                                                            height:
                                                                HeightDimensions
                                                                    .h_30,
                                                            width:
                                                                HeightDimensions
                                                                    .h_30,
                                                            decoration: const BoxDecoration(
                                                                color: AppColors
                                                                    .yellow,
                                                                shape: BoxShape
                                                                    .circle),
                                                            child: Image.asset(
                                                                Images.phone,
                                                                scale: 3.5)),
                                                        HorizontalSpacing(
                                                            width:
                                                                WidthDimensions
                                                                    .w_10),
                                                        OZTextWidget(
                                                          title: 'Phone',
                                                          style: AppTextStyle
                                                              .themeBoldNormalTextStyle(
                                                                  fontSize:
                                                                      FontSize
                                                                          .sp_14,
                                                                  color: controller.phone
                                                                      ? AppColors
                                                                          .white
                                                                      : Colors
                                                                          .black),
                                                        ),
                                                      ],
                                                    )
                                                  : OZTextWidget(
                                                      title: 'Phone',
                                                      style: AppTextStyle
                                                          .themeBoldNormalTextStyle(
                                                              fontSize: FontSize
                                                                  .sp_14,
                                                              color: controller
                                                                      .phone
                                                                  ? AppColors
                                                                      .white
                                                                  : Colors
                                                                      .black),
                                                    ),
                                            ),
                                          ),
                                        )),
                                      ],
                                    ),
                                  ),
                                  VerticalSpacing(
                                      height: HeightDimensions.h_45),
                                  controller.email
                                      ? Form(
                                          key: controller.formKey,
                                          child: Column(
                                            children: [
                                              OzTextField(
                                                  style: AppTextStyle
                                                      .normalTextStyle(
                                                          FontSize.sp_12,
                                                          Colors.black),
                                                  height: HeightDimensions.h_50,
                                                  floatingLabelBehavior:
                                                      FloatingLabelBehavior
                                                          .auto,
                                                  controller: controller
                                                      .emailTextController,
                                                  label: "Email",
                                                  validator:
                                                      Validator.emailValidate,
                                                  prefixIcon: Image.asset(
                                                      Images.emailIcon,
                                                      scale: 3.5)),
                                              VerticalSpacing(
                                                  height:
                                                      HeightDimensions.h_20),
                                              OzTextField(
                                                style: AppTextStyle
                                                    .normalTextStyle(
                                                        FontSize.sp_12,
                                                        Colors.black),
                                                heightEnable: true,
                                                height: HeightDimensions.h_50,
                                                controller: controller
                                                    .passwordTextController,
                                                label: "Password",
                                                isObscureText:
                                                    controller.isEyeON,
                                                validator:
                                                    Validator.passwordValidate,
                                                prefixIcon: Image.asset(
                                                    Images.password,
                                                    scale: 3.5),
                                                sufixIcon: controller.isEyeON ==
                                                        true
                                                    ? GestureDetector(
                                                        onTap: () {
                                                          controller.onEye();
                                                        },
                                                        child: Image.asset(
                                                          Images.eyesOff,
                                                          scale: 6.5,
                                                        ))
                                                    : GestureDetector(
                                                        onTap: () {
                                                          controller.onEye();
                                                        },
                                                        child: Image.asset(
                                                            Images
                                                                .passwordVisible,
                                                            scale: 3.5),
                                                      ),
                                              ),
                                              VerticalSpacing(
                                                  height:
                                                      HeightDimensions.h_15),
                                              Padding(
                                                padding: EdgeInsets.only(
                                                  left: WidthDimensions.w_15,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () =>
                                                              controller
                                                                  .onRemember(),
                                                          child: OzContainer(
                                                            height:
                                                                HeightDimensions
                                                                    .h_15,
                                                            width:
                                                                HeightDimensions
                                                                    .h_15,
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            4),
                                                                border: Border.all(
                                                                    color: AppColors
                                                                        .appColor)),
                                                            child: controller
                                                                    .isRemember
                                                                ? const Icon(
                                                                    Icons.check,
                                                                    size: 14,
                                                                    color: AppColors
                                                                        .appColor,
                                                                  )
                                                                : const SizedBox
                                                                    .shrink(),
                                                          ),
                                                        ),
                                                        HorizontalSpacing(
                                                            width:
                                                                WidthDimensions
                                                                    .w_8),
                                                        OZTextWidget(
                                                            title:
                                                                'Remember me',
                                                            style: AppTextStyle
                                                                .normalTextStyle(
                                                                    FontSize
                                                                        .sp_11,
                                                                    Colors
                                                                        .black)),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                        onTap: () {
                                                          Get.toNamed(
                                                              AppRoutes.forgot);
                                                        },
                                                        child: OZTextWidget(
                                                            title:
                                                                'Forgot password?',
                                                            style: AppTextStyle
                                                                .normalTextStyle(
                                                                    FontSize
                                                                        .sp_10,
                                                                    Colors
                                                                        .black))),
                                                  ],
                                                ),
                                              ),
                                              VerticalSpacing(
                                                  height:
                                                      HeightDimensions.h_30),
                                              OzTextButton(
                                                  loading:
                                                      controller.buttonLoading,
                                                  title: 'Login',
                                                  margin: EdgeInsets.zero,
                                                  onTap: () => controller
                                                      .login(context)),
                                            ],
                                          ),
                                        )
                                      : Form(
                                          key: controller.phoneKey,
                                          child: Column(
                                            children: [
                                              OzTextField(
                                                  style: AppTextStyle
                                                      .normalTextStyle(
                                                          FontSize.sp_12,
                                                          Colors.black),
                                                  heightEnable: true,
                                                  height: HeightDimensions.h_50,
                                                  label: "Phone",
                                                  validator: Validator
                                                      .phoneNumberValidate,
                                                  controller: controller
                                                      .phoneController,
                                                  prefixIcon: Image.asset(
                                                      Images.phoneIcon,
                                                      scale: 2.5)),
                                              VerticalSpacing(
                                                  height:
                                                      HeightDimensions.h_45),
                                              OzTextButton(
                                                  loading:
                                                      controller.buttonLoading,
                                                  title: 'Send OTP',
                                                  margin: EdgeInsets.zero,
                                                  onTap: () => controller
                                                      .phoneLogin(context)),
                                            ],
                                          ),
                                        ),
                                  Padding(
                                      padding: EdgeInsets.only(
                                          bottom: MediaQuery.of(context)
                                              .viewInsets
                                              .bottom))
                                ]),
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
