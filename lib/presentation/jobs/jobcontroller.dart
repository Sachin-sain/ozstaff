import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';
import 'package:ozstaff/datasource/repository_Impl/job_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class JobController extends GetxController {
  bool isAllJob = true;
  bool appliedJobs = false;
  final JobRepositoryImpl jobRepositoryImpl = JobRepositoryImpl();
  List<Job> jobsList = [];
  bool loading = false;
  onJob() {
    isAllJob = true;
    appliedJobs = false;
    update([ControllerBuilders.jobController]);
  }

  onApplied() {
    isAllJob = false;
    appliedJobs = true;
    update([ControllerBuilders.jobController]);
  }

  jobs(BuildContext context) async {
    //loading = true;
    var data = await jobRepositoryImpl.jobs();
    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);
        loading = false;
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
      }
    }, (r) {
      String message = r.message ?? '';
      jobsList.clear();
      jobsList = r.data ?? [];
      update([
        ControllerBuilders.jobController,
      ]);
      ToastUtils.showCustomToast(context, message, true);
      loading = false;
      update([
        ControllerBuilders.jobController,
      ]);
    });
  }

  List<Job> getaAplicableJobs() {
    if (isAllJob) {
      return jobsList
          .where((element) =>
              element.jobApplicantStatus?.contains(Constants.nonApplied) ??
              false)
          .toList();
    }
    return jobsList
        .where((element) =>
            !(element.jobApplicantStatus?.contains(Constants.nonApplied) ??
                true))
        .toList();
  }
}
