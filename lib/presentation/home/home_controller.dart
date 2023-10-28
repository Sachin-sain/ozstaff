import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';
import 'package:ozstaff/datasource/remote/models/response/profile_response.dart';
import 'package:ozstaff/datasource/repository_Impl/auth_repository_impl.dart';
import 'package:ozstaff/datasource/repository_Impl/job_repository_impl.dart';
import 'package:ozstaff/datasource/repository_Impl/profile_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:ozstaff/datasource/remote/models/request/availability_request.dart';
import 'package:ozstaff/datasource/repository_Impl/home_repository_impl.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class HomeController extends GetxController {
  final HomeRepositoryImpl homeRepositoryImpl = HomeRepositoryImpl();
  final JobRepositoryImpl jobRepositoryImpl = JobRepositoryImpl();
  List<Job> jobsList = [];

  final controller = ValueNotifier<bool>(true);
  changeAvailability(BuildContext context, AvailabilityRequest req) async {
    var data = await homeRepositoryImpl.changeAvailability(req);
    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([ControllerBuilders.loginController]);
      }
    }, (r) {
      update([ControllerBuilders.homeController]);
    });
    update([ControllerBuilders.homeController]);
  }

  jobs(BuildContext context) async {
    //loading = true;
    var data = await jobRepositoryImpl.jobs();
    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);
        // loading = false;
      }
    }, (r) {
      String message = r.message ?? '';
      // if (message == 'Jobs') {
      jobsList.clear();
      jobsList = r.data ?? [];
      update([
        ControllerBuilders.homeController,
      ]);
      //}
      ToastUtils.showCustomToast(context, message, true);
      //loading = false;
      update([
        ControllerBuilders.homeController,
      ]);
    });
  }
}
