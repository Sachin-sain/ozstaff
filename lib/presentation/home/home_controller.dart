import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/response/dashboard_response.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';
import 'package:ozstaff/datasource/repository_Impl/dashboard_repository.impl.dart';
import 'package:ozstaff/datasource/repository_Impl/job_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:ozstaff/datasource/remote/models/request/availability_request.dart';
import 'package:ozstaff/datasource/repository_Impl/home_repository_impl.dart';

class HomeController extends GetxController {
  final HomeRepositoryImpl homeRepositoryImpl = HomeRepositoryImpl();
  final JobRepositoryImpl jobRepositoryImpl = JobRepositoryImpl();
  final DashboardRepositoryImpl dashboardRepositoryImpl =
      DashboardRepositoryImpl();
  List<ShiftRequest> shifts = [];

  List<Job> jobsList = [];
  bool isLoading = false;
  bool changeStatus =
      LocalStorage.getString(GetXStorageConstants.availability) == '2'
          ? true
          : false;

  fetchDashboard(BuildContext context) async {
    var data = await dashboardRepositoryImpl.getDashoard();
    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([ControllerBuilders.homeController]);
      }
    }, (r) {
      shifts = r.data?.shiftRequest ?? [];
      update([ControllerBuilders.homeController]);
    });
    update([ControllerBuilders.homeController]);
  }

  changeAvailability(BuildContext context, String status, String reason) async {
    final req = AvailabilityRequest(status: status, availabilityReason: reason);
    var data = await homeRepositoryImpl.changeAvailability(req);
    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([ControllerBuilders.homeController]);
      }
    }, (r) {
      changeStatus = r.data?.employeeType == 2 ? true : false;
      LocalStorage.writeString(GetXStorageConstants.availability,
          r.data?.employeeType == 2 ? '2' : '1');
      update([ControllerBuilders.homeController]);
    });
    update([ControllerBuilders.homeController]);
  }

  requestSimilarJobs(BuildContext context) async {
    isLoading = true;
    var data = await jobRepositoryImpl.jobs();
    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);
        isLoading = false;
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([ControllerBuilders.homeController]);
      }
    }, (r) {
      jobsList.clear();
      jobsList = r.data ?? [];
      isLoading = false;
      update([ControllerBuilders.homeController]);
    });
  }
}
