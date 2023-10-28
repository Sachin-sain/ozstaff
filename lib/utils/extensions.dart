import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';

extension Logout on GetxController {
  void logoutUser() {
    clearUserData();
    Get.offAllNamed(AppRoutes.login);
  }

  void clearUserData() {
    LocalStorage.clearValueByKey(GetXStorageConstants.authToken);
    LocalStorage.clearValueByKey(GetXStorageConstants.userId);
    LocalStorage.clearValueByKey(GetXStorageConstants.isUserLogged);
    LocalStorage.clearValueByKey(GetXStorageConstants.email);
    LocalStorage.clearValueByKey(GetXStorageConstants.profilePic);
    LocalStorage.clearValueByKey(GetXStorageConstants.availability);
  }
}
