import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/remote/models/request/change_shift_request.dart';
import 'package:ozstaff/datasource/remote/models/response/dashboard_response.dart';
import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';
import 'package:ozstaff/datasource/repository_Impl/dashboard_repository.impl.dart';
import 'package:ozstaff/datasource/repository_Impl/shift_repositor_impl.dart';
import 'package:ozstaff/presentation/dashboard/dashboard.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:ozstaff/utils/extensions.dart';

class ShiftController extends GetxController {
  final ShiftsRepositoryImpl shiftRepositoryImpl = ShiftsRepositoryImpl();
  final DashboardRepositoryImpl dashboardRepositoryImpl =
      DashboardRepositoryImpl();
  bool isLoading = false;
  List<WeeklyShift> previousWeek = [];
  List<WeeklyShift> currentWeek = [];
  List<WeeklyShift> nextWeek = [];
  final listScrollController = ScrollController();

  bool previous = false;
  bool current = true;
  bool next = false;

  onPrevious() {
    scrollToLatestTicket();
    previous = true;
    current = false;
    next = false;
    update([ControllerBuilders.shiftController]);
  }

  onCurrent() {
    scrollToLatestTicket();
    previous = false;
    current = true;
    next = false;
    update([ControllerBuilders.shiftController]);
  }

  onNext() {
    scrollToLatestTicket();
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

  bool isCompletedShift(WeeklyShift shift) {
    return shift.jobseekerShiftCheckoutDatetime != null &&
        shift.jobseekerShiftCheckinDatetime != null;
  }

  String durationInDays(WeeklyShift shift) {
    final days = shift.workDuration ?? 0;
    final suffix = days > 1 ? 'Days' : 'Day';
    return '$days $suffix';
  }

  String durationInHours(WeeklyShift shift) {
    final days = shift.workDuration ?? 0;
    final suffix = days > 1 ? 'Hrs' : 'Hr';
    return '$days $suffix';
  }

  String durationInWeeks(WeeklyShift shift) {
    final days = shift.workDuration ?? 0;
    final suffix = days > 1 ? 'Weeks' : 'Week';
    return '$days $suffix';
  }

  String getShiftDateFormatted(WeeklyShift shift) {
    if ((shift.shiftInterval ?? '')
        .toLowerCase()
        .contains('Weekly'.toLowerCase())) {
      final start = (shift.shiftStart?.toDateString(DateFormats.eDDMMM) ?? '');
      final end = (shift.shiftEnd?.toDateString(DateFormats.eDDMMM) ?? '');
      return '$start to $end';
    }
    return (shift.shiftStart?.toDateString(DateFormats.eDDMMM) ?? '');
    //shiftInterval
  }

  String getWorkDuration(WeeklyShift shift, bool inDays) {
    return (shift.workDuration ?? 0).getHoursFromMins();
    // return inDays ? durationInDays(shift) : durationInHours(shift);
  }

  String getWorkTime(WeeklyShift shift) {
    final startTime = shift.shiftStart?.toDateString(DateFormats.hhmma) ?? '';
    final endTime = shift.shiftEnd?.toDateString(DateFormats.hhmma) ?? '';
    return '$startTime to $endTime';
  }

  void scrollToLatestTicket() {
    if (listScrollController.hasClients) {
      final position = listScrollController.position.minScrollExtent;
      listScrollController.jumpTo(position);
    }
  }

  updateShift(BuildContext context, String status, String shiftId,
      String reason) async {
    isLoading = true;
    update([
      ControllerBuilders.shiftDetailsController,
    ]);
    var data = await dashboardRepositoryImpl.changeShiftStatus(
        ChangeShiftRequest(status: status, shiftId: shiftId, reason: reason));
    isLoading = false;

    data.fold((l) {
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
        update([
          ControllerBuilders.shiftDetailsController,
        ]);
      }
    }, (r) {
      CommonAlert.showAlert(
          context: context,
          message: r.message ?? '',
          forceAlert: true,
          onTap: () {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => DashBoard(index: 0)));
          });

      update([
        ControllerBuilders.shiftDetailsController,
      ]);
    });
    update([
      ControllerBuilders.shiftDetailsController,
    ]);
  }

  fetchShifts(BuildContext context) async {
    isLoading = true;
    update([ControllerBuilders.shiftController]);

    var data = await shiftRepositoryImpl.getWeeklyShifts();
    isLoading = false;
    data.fold((l) {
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
