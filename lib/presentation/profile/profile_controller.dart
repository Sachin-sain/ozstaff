import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/profile_response.dart';
import 'package:ozstaff/datasource/repository_Impl/auth_repository_impl.dart';
import 'package:ozstaff/datasource/repository_Impl/profile_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileController extends GetxController {
  bool buttonLoading = false;
  bool isLoading = false;
  Data? profile;
  final AuthRepositoryImpl authRepositoryImpl = AuthRepositoryImpl();
  final ProfileRepositoryImpl profileRepositoryImpl = ProfileRepositoryImpl();

  onUrlLaunch(String data) async {
    final url = Uri.parse(data);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.platformDefault);
    } else {
      throw 'Could not launch $url';
    }
  }

  logout(BuildContext context) async {
    buttonLoading = true;
    update([ControllerBuilders.logoutController]);
    var data = await authRepositoryImpl.logout();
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
        Navigator.pop(context);

        update([ControllerBuilders.loginController]);
      }
    }, (r) {
      buttonLoading = false;
      logoutUser();
      update([ControllerBuilders.logoutController]);
    });
    update([ControllerBuilders.logoutController]);
  }

  getProfile(BuildContext context) async {
    isLoading = true;
    var data = await profileRepositoryImpl.getProfile();
    isLoading = false;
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
        update([ControllerBuilders.loginController]);
      }
    }, (r) {
      profile = r.data;
      update([ControllerBuilders.logoutController]);
    });
    update([ControllerBuilders.logoutController]);
  }
}
