import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/create_password_request.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';

import '../../../datasource/repository_Impl/auth_repository_impl.dart';

class CreatePasswordController extends GetxController {
  bool buttonLoading = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  AuthRepositoryImpl repositoryImpl = AuthRepositoryImpl();

  otp(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      buttonLoading = true;
      update([ControllerBuilders.createPassword]);
      var request = CreatePasswordRequest(
          password: passwordController.text,
          passwordConfirmation: confirmPasswordController.text);
      var data = await repositoryImpl.createPassword(request);
      data.fold((l) {
        if (l is ServerFailure) {
          CommonAlert.showAlert(
              context: context,
              message: l.message,
              forceAlert: l.type == ExceptionType.logout,
              onTap: () {
                if (l.type == ExceptionType.logout) {
                  logoutUser();
                }
              });
          buttonLoading = false;
          update([ControllerBuilders.createPassword]);
        }
      }, (r) {
        String message = r.message ?? '';
        CommonAlert.showAlert(context: context, message: message);
        buttonLoading = false;
        update([ControllerBuilders.createPassword]);
      });
      update([ControllerBuilders.createPassword]);
    } else {}
  }
}
