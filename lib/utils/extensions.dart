import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/request/chat_reply_request.dart';
import 'package:ozstaff/widgets/Oz_staff_dailog.dart';
import 'package:url_launcher/url_launcher.dart';

extension Logout on GetxController {
  void logoutUser() {
    FirebaseAuth.instance.signOut();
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

  DateTime? getDate() {
    DateTime parsedDate = DateTime.parse(this);
    return parsedDate;
  }
}

extension HoursOnMins on int {
  getHoursFromMins() {
    final hours = (this ~/ 60);
    final mins = this % 60;
    if (hours <= 0 && mins <= 0) {
      return '0 hr';
    }
   else if (hours > 0 && mins == 0) {
      return '$hours ${hours == 1 ? 'hr' : 'hrs'}';
    }
     else if (hours == 0 && mins > 0) {
      return '$mins ${mins == 1 ? 'min' : 'mins'}';
    }
     else if (hours > 0 && mins > 0) {
      return '$hours ${hours == 1 ? 'hr' : 'hrs'} $mins ${mins == 1 ? 'min' : 'mins'}';
    }
    return '';
  }
}

extension DateFormating on DateTime {
  bool isSameDay(DateTime dateB) {
    return year == dateB.year && month == dateB.month && day == dateB.day;
  }

  String toDateString(
    String toFormat,
  ) {
    return DateFormat(toFormat).format(this);
  }

  /// Returns the difference (in full days) between the provided date and today.
  int calculateDifference() {
    DateTime now = DateTime.now();
    return DateTime(year, month, day)
        .difference(DateTime(now.year, now.month, now.day))
        .inDays;
  }

  /// Returns the difference (in mins) between the provided date and today.
  int calculateDifferenceInMins() {
    DateTime now = DateTime.now();
    //22:29:38--- 18:31:32
    //20:22:38 --- 20:31:38
    // result -60  120

    final dddd = DateTime(year, month, day, hour, minute, second, millisecond)
        .difference(DateTime(now.year, now.month, now.day, now.hour, now.minute,
            now.second, now.millisecond))
        .inMinutes;
    return dddd;
  }
}

extension CommonAlert on Widget {
  static showAlert(
      {required BuildContext context,
      required String message,
      String buttonText = 'Okay',
      bool forceAlert = false,
      Function? onTap}) {
    return showDialog(
        barrierDismissible: !forceAlert,
        context: context,
        builder: (context) {
          return OzStaffDialog(
            title: message,
            buttonTitle: buttonText,
            onTap: () {
              if (onTap != null) {
                onTap();
              }
            },
          );
        }).then((value) {
      if (onTap != null) {
        onTap();
      }
    });
  }

  static showAlertWithSingleCTAHandler(
      {required BuildContext context,
      required String message,
      String buttonText = 'Okay',
      bool forceAlert = false,
      Function? onTap}) {
    return showDialog(
        barrierDismissible: !forceAlert,
        context: context,
        builder: (context) {
          return OzStaffDialog(
            title: message,
            buttonTitle: buttonText,
            onTap: () {
              if (onTap != null) {
                onTap();
              }
            },
          );
        });
  }
}

extension DateTimeExtension on DateTime {
  String timeAgo({bool numericDates = true}) {
    final date2 = DateTime.now();
    final difference = date2.difference(this);
    if ((difference.inDays / 7).floor() >= 2) {
      return toDateString(DateFormats.ddMMMyyyy);
    } else if ((difference.inDays / 7).floor() >= 1) {
      return (numericDates) ? '1 week ago' : 'Last week';
    } else if (difference.inDays >= 2) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays >= 1) {
      return (numericDates) ? '1 day ago' : 'Yesterday';
    } else if (difference.inHours >= 2) {
      return '${difference.inHours} hours ago';
    } else if (difference.inHours >= 1) {
      return (numericDates) ? '1 hour ago' : 'An hour ago';
    } else if (difference.inMinutes >= 2) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inMinutes >= 1) {
      return (numericDates) ? '1 minute ago' : 'A minute ago';
    } else if (difference.inSeconds >= 3) {
      return '${difference.inSeconds} seconds ago';
    } else {
      return 'Just now';
    }
  }
}

extension StringExtension on String {
  String capitalizeFirstChar() {
    return isNotEmpty
        ? "${this[0].toUpperCase()}${substring(1).toLowerCase()}"
        : '';
  }
}

class Launcher {
  static void launchCallerTo(String number) async {
    Uri url = Uri(scheme: "tel", path: number);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}

extension Substring on String {
  String firstCharOnly() {
    return isNotEmpty ? this[0] : '';
  }
}

extension Chat on ChatReplyRequest {
  bool isSenderMe() {
    final firebaseID = LocalStorage.getString(GetXStorageConstants.firebaseID);
    return senderKey == firebaseID;
  }
}
