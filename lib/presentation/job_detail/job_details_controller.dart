import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';
import 'package:ozstaff/datasource/repository_Impl/job_repository_impl.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class JobDetailsController extends GetxController {
  bool isJobApplied(Job? job) {
    return !(job?.jobApplicantStatus
            ?.toLowerCase()
            .contains(Constants.nonApplied.toLowerCase()) ??
        true);
  }
}
