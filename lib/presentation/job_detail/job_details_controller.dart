import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/job_apply_request.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';
import 'package:ozstaff/datasource/repository_Impl/job_repository_impl.dart';
import 'package:ozstaff/presentation/dashboard/dashboard.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/Oz_staff_dailog.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class JobDetailsController extends GetxController {
  bool loading = false;
  bool isDisable = false;
  final JobRepositoryImpl jobRepositoryImpl = JobRepositoryImpl();
  Job? curretJob;
  bool isJobApplied(Job? job) {
    curretJob = job;
    return !(job?.jobApplicantStatus
            ?.toLowerCase()
            .contains(Constants.nonApplied.toLowerCase()) ??
        true);
  }

  Job? getCurrentJob() {
    return curretJob;
  }

  applyJob(BuildContext context, String jobId, int status) async {
    loading = true;
    isDisable = true;
    var data = await jobRepositoryImpl
        .applyjob(JobApplyRequest(jobId: jobId, status: '$status'));
    loading = false;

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
        update([ControllerBuilders.jobDetailsController]);
      }
    }, (r) {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return OzStaffDialog(
              title:
                  "Thanks for applying the Job, Our recruitment will revert back to you shortly.",
              buttonTitle: 'Okay',
              onTap: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => DashBoard(index: 1)));
              },
              onTapCross: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => DashBoard(index: 1)));
              },
            );
          });
      curretJob?.jobApplicantStatus = 'applied';
      isDisable = false;
      update([ControllerBuilders.jobDetailsController]);
    });
  }
}
