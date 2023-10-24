
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/otp_request.dart';
import 'package:ozstaff/datasource/repository_Impl/auth_repository_impl.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class OtpController extends GetxController {
  bool buttonLoading = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController otpController = TextEditingController();
  AuthRepositoryImpl repositoryImpl = AuthRepositoryImpl();
  final type = Get.arguments['type'];
  final email = Get.arguments['email'];
  final mobile = Get.arguments['mobile'];

  otp(BuildContext context) async {
    if(formKey.currentState!.validate()) {
      buttonLoading = true;
      update([ControllerBuilders.otp]);
      var request = OtpRequest(
        login: type == 'email' ? email : mobile,
        otp: otpController.text,
        type: type == 'email' ? 'email' : 'mobile',
      );
      var data = await repositoryImpl.otp(request);
      data.fold((l) {
        if (l is ServerFailure) {
          ToastUtils.showCustomToast(context, l.message ?? '', false);
          buttonLoading = false;
          update([ControllerBuilders.otp]);
        }
      }, (r) {
        String message = r.message ?? '';
        ToastUtils.showCustomToast(context, message, true);
        buttonLoading = false;
        Get.toNamed(AppRoutes.dashBoard);
        update([ControllerBuilders.otp]);
      }
      );
      update([ControllerBuilders.otp]);
    }
    else{}
  }
}