import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/notification_request.dart';
import 'package:ozstaff/datasource/remote/models/response/notification_response.dart';
import 'package:ozstaff/datasource/repository_Impl/home_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class NotificationController extends GetxController {
  bool loading = false;
  List<NotificationData> notificationList = [];
  final HomeRepositoryImpl homeRepositoryImpl = HomeRepositoryImpl();

  getNotifications(BuildContext context) async {
    loading = true;
    update([ControllerBuilders.notificationController]);
    var req = NotificationRequest(page: 1, status: 'all');
    var data = await homeRepositoryImpl.getNotification(req);
    data.fold((l) {
      if (l is ServerFailure) {
        loading = false;
        CommonAlert.showAlert(
            context: context,
            message: l.message,
            forceAlert: l.type == ExceptionType.logout,
            onTap: () {
              if (l.type == ExceptionType.logout) {
                logoutUser();
              }
            });
        update([ControllerBuilders.notificationController]);
      }
    }, (r) {
      notificationList.clear();
      notificationList.addAll(r.data ?? []);
      loading = false;
      update([ControllerBuilders.notificationController]);
    });
  }
}
