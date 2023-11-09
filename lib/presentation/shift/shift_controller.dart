import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/response/dashboard_response.dart';
import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';
import 'package:ozstaff/datasource/repository_Impl/shift_repositor_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:ozstaff/utils/extensions.dart';

class ShiftController extends GetxController {
  final ShiftsRepositoryImpl shiftRepositoryImpl = ShiftsRepositoryImpl();
  bool isLoading = false;
  List<WeeklyShift> previousWeek = [];
  List<WeeklyShift> currentWeek = [];
  List<WeeklyShift> nextWeek = [];

  bool previous = false;
  bool current = true;
  bool next = false;

  onPrevious() {
    previous = true;
    current = false;
    next = false;
    update([ControllerBuilders.shiftController]);
  }

  onCurrent() {
    previous = false;
    current = true;
    next = false;
    update([ControllerBuilders.shiftController]);
  }

  onNext() {
    previous = false;
    current = false;
    next = true;
    update([ControllerBuilders.shiftController]);
  }

  List<WeeklyShift> getApplicableShifts() {
    if (current) {
      return currentWeek;
    } else if (previous) {
      return previousWeek;
    }
    return nextWeek;
  }

  String getWorkTime(WeeklyShift shift) {
    final startTime = shift.shiftStart?.toDateString(DateFormats.hhmma) ?? '';
    final endTime = shift.shiftEnd?.toDateString(DateFormats.hhmma) ?? '';
    return '$startTime to $endTime';
  }

  RequestedShift getFormattedShifts(WeeklyShift shift) {
    return RequestedShift(
      id: shift.id,
      companyName: shift.companyName,
      address: shift.address,
      departmentName: shift.departmentName,
      industry: shift.industry,
      position: shift.position,
      siteName: shift.siteName,
      siteShowAddress: shift.siteAddress,
      siteLatitude: shift.siteLatitude,
      siteLongitude: shift.siteLongitude,
      masterShiftId: shift.masterShiftId,
      shiftStart: shift.shiftStart,
      shiftEnd: shift.shiftEnd,
      shiftLatitude: shift.shiftLatitude,
      shiftLongitude: shift.shiftLongitude,
      createdDate: shift.createdAt,
      updatedAt: shift.updatedAt,
      shiftBreak: shift.shiftBreak,
      workDuration: shift.workDuration,
      isShiftAccepted: shift.isShiftAccepted,
      status: shift.status,
      batch: shift.batch,
    );
  }

  fetchShifts(BuildContext context) async {
    isLoading = true;
    update([ControllerBuilders.shiftController]);

    var data = await shiftRepositoryImpl.getWeeklyShifts();
    isLoading = false;
    data.fold((l) {
      if (l is ServerFailure) {
        ToastUtils.showCustomToast(context, l.message, false);
        if (l.type == ExceptionType.logout) {
          logoutUser();
        }
        update([ControllerBuilders.shiftController]);
      }
    }, (r) {
      currentWeek = r.data?.currentWeek ?? [];
      nextWeek = r.data?.nextWeek ?? [];
      previousWeek = r.data?.previousWeek ?? [];

      update([ControllerBuilders.shiftController]);
    });
    update([ControllerBuilders.shiftController]);
  }
}
