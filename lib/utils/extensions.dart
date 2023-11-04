import 'package:get/get.dart';
import 'package:intl/intl.dart';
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

extension DateConversion on String {
  String? toDateStringFor(
    String toFormat,
    String fromFormat,
  ) {
    var inputFormat = DateFormat(fromFormat);
    var inputDate = inputFormat.parse(this); // <-- dd/MM 24H format

    var outputFormat = DateFormat(toFormat);
    var outputDate = outputFormat.format(inputDate);
    return outputDate;
  }
}

extension DateFormating on DateTime {
  String toDateString(
    String toFormat,
  ) {
    return DateFormat(toFormat).format(this);
  }
}

extension StringExtension on String {
  String capitalizeFirstChar() {
    return isNotEmpty
        ? "${this[0].toUpperCase()}${substring(1).toLowerCase()}"
        : '';
  }
}
