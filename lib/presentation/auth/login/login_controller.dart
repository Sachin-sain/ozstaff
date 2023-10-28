import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/login_request.dart';
import 'package:ozstaff/datasource/remote/models/request/phone_login_request.dart';
import 'package:ozstaff/datasource/repository_Impl/auth_repository_impl.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:flutter/foundation.dart';

class LoginController extends GetxController {
  bool email = true;
  bool phone = false;
  bool buttonLoading = false;
  bool isEyeON = true;
  bool isRemember = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  GlobalKey<FormState> phoneKey = GlobalKey<FormState>();
  TextEditingController emailTextController =
      TextEditingController(text: kDebugMode ? 'test@ozstaff.com' : '');
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordTextController =
      TextEditingController(text: kDebugMode ? 'Demo@2023' : '');
  AuthRepositoryImpl repositoryImpl = AuthRepositoryImpl();

  onEmail() {
    email = true;
    phone = false;
    update([ControllerBuilders.loginController]);
  }

  onPhone() {
    email = false;
    phone = true;
    update([ControllerBuilders.loginController]);
  }

  onEye() {
    isEyeON = !isEyeON;
    update([ControllerBuilders.loginController]);
  }

  onRemember() {
    isRemember = !isRemember;
    update([ControllerBuilders.loginController]);
  }

  login(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      buttonLoading = true;
      update([ControllerBuilders.loginController]);
      var request = LoginRequest(
          email: emailTextController.text,
          password: passwordTextController.text,
          deviceToken: 'abc',
          deviceType: defaultTargetPlatform == TargetPlatform.android
              ? "android"
              : 'ios');
      var data = await repositoryImpl.login(request);
      data.fold((l) {
        if (l is ServerFailure) {
          ToastUtils.showCustomToast(context, l.message ?? '', false);
          buttonLoading = false;
          update([ControllerBuilders.loginController]);
        }
      }, (r) {
        // String message = r.message ?? '';
        // ToastUtils.showCustomToast(context, message, true);
        buttonLoading = false;
        Get.toNamed(AppRoutes.otp,
            arguments: {'email': emailTextController.text, 'type': "email"});
        update([ControllerBuilders.loginController]);
      });
      update([ControllerBuilders.loginController]);
    } else {}
  }

  phoneLogin(BuildContext context) async {
    if (phoneKey.currentState!.validate()) {
      buttonLoading = true;
      update([ControllerBuilders.loginController]);
      var request = PhoneLoginRequest(mobile: phoneController.text);
      var data = await repositoryImpl.phoneLogin(request);
      data.fold((l) {
        if (l is ServerFailure) {
          ToastUtils.showCustomToast(context, l.message ?? '', false);
          buttonLoading = false;
          update([ControllerBuilders.loginController]);
        }
      }, (r) {
        String message = r.message ?? '';
        ToastUtils.showCustomToast(context, message, true);
        buttonLoading = false;
        Get.toNamed(AppRoutes.otp, arguments: {
          'mobile': phoneController.text,
          'type': "mobile",
        });
        update([ControllerBuilders.loginController]);
      });
      update([ControllerBuilders.loginController]);
    } else {}
  }
}
