import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/repository_Impl/auth_repository_impl.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class ProfileController extends GetxController {
  bool buttonLoading = false;
  final AuthRepositoryImpl authRepositoryImpl = AuthRepositoryImpl();

  logout(BuildContext context) async {
      buttonLoading = true;
      update([ControllerBuilders.logoutController]);
      var data = await authRepositoryImpl.logout();
      data.fold((l) {
        if (l is ServerFailure) {
          ToastUtils.showCustomToast(context, l.message ?? '', false);
          buttonLoading = false;
          Navigator.pop(context);
          update([ControllerBuilders.loginController]);
        }
      }, (r) {
        String message = r.message ?? '';
        ToastUtils.showCustomToast(context, message, true);
        buttonLoading = false;
        Get.toNamed(AppRoutes.login);
        Get.reset();
        LocalStorage.clear();
        update([ControllerBuilders.logoutController]);
      }
      );
      update([ControllerBuilders.logoutController]);
    }
  }
