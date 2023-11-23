import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/job_apply_request.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';
import 'package:ozstaff/datasource/repository_Impl/job_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/Oz_staff_dailog.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class JobController extends GetxController {
  bool isAllJob = true;
  bool isDisable = false;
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

  skipJob(BuildContext context, int jobId) {
    jobsList.removeWhere((element) => (element.jobId ?? '') == jobId);
    update([ControllerBuilders.jobController]);
  }

  applyJob(BuildContext context, String jobId, int status) async {
    loading = true;
    isDisable = true;
    update([ControllerBuilders.jobController]);

    var data = await jobRepositoryImpl
        .applyjob(JobApplyRequest(jobId: jobId, status: "$status"));
    data.fold((l) {
      loading = false;
      isDisable = false;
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
        update([ControllerBuilders.jobController]);
      }
    }, (r) {
      if (status == 0) {
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return OzStaffDialog(
                title:
                    "Thanks for applying the Job, Our recruitment will revert back to you shortly.",
                buttonTitle: 'Okay',
                onTap: () {
                  jobs(context);
                },
                onTapCross: () {
                  jobs(context);
                },
              );
            });
      } else {
        jobs(context);
      }
      isDisable = false;
      update([ControllerBuilders.jobController]);
    });
  }

  jobs(BuildContext context) async {
    loading = true;
    var data = await jobRepositoryImpl.jobs();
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
      }
    }, (r) {
      jobsList.clear();
      jobsList = r.data ?? [];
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
