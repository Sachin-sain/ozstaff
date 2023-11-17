import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/forgot_password.dart';
import 'package:ozstaff/datasource/repository_Impl/auth_repository_impl.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class ForgotPasswordController extends GetxController {
  bool buttonLoading = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  AuthRepositoryImpl repositoryImpl = AuthRepositoryImpl();

  forgotPassword(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      buttonLoading = true;
      update([ControllerBuilders.forgotPassword]);
      var request = ForgotPasswordRequest(
        email: emailController.text,
      );
      var data = await repositoryImpl.forgotPassword(request);
      data.fold((l) {
        if (l is ServerFailure) {
          ToastUtils.showCustomToast(context, l.message ?? '', false);
          buttonLoading = false;
          update([ControllerBuilders.forgotPassword]);
        }
      }, (r) {
        String message = r.message ?? '';
        ToastUtils.showCustomToast(context, message, true);
        buttonLoading = false;
        Get.toNamed(AppRoutes.otp,
            arguments: {'email': emailController.text, 'type': 'email'});
        // Get.toNamed(AppRoutes.login);
        update([ControllerBuilders.forgotPassword]);
      });
      update([ControllerBuilders.forgotPassword]);
    } else {}
  }
}
