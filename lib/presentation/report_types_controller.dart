import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/report_types_response.dart';
import 'package:ozstaff/datasource/repository_Impl/report_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class ReportController extends GetxController {
  final ReportRepositoryImpl _repositoryImpl = ReportRepositoryImpl();
  bool isLoading = false;
  List<ReportTypes> reportTypesList = [];

  reportTypes(BuildContext context) async {
    isLoading = true;
    var data = await _repositoryImpl.reportTypes();
    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message ?? '', false);
        isLoading = false;
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([ControllerBuilders.reportController]);
      }
    }, (r) {
      isLoading = false;
      String message = r.message ?? '';
      reportTypesList.clear();
      reportTypesList.addAll(r.data ?? []);
      ToastUtils.showCustomToast(context, message, true);
      update([ControllerBuilders.reportController]);
    });
    update([ControllerBuilders.reportController]);
  }
}
