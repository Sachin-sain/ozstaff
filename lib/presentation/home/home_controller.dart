import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/request/attendence_request.dart';
import 'package:ozstaff/datasource/remote/models/request/change_shift_request.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';
import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';
import 'package:ozstaff/datasource/repository_Impl/attendence_repository_impl.dart';
import 'package:ozstaff/datasource/repository_Impl/dashboard_repository.impl.dart';
import 'package:ozstaff/datasource/repository_Impl/job_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/utils/utility.dart';
import 'package:ozstaff/widgets/snackbar.dart';
import 'package:ozstaff/datasource/remote/models/request/availability_request.dart';
import 'package:ozstaff/datasource/repository_Impl/home_repository_impl.dart';

class HomeController extends GetxController {
  final HomeRepositoryImpl homeRepositoryImpl = HomeRepositoryImpl();
  final JobRepositoryImpl jobRepositoryImpl = JobRepositoryImpl();
  final AttendenceRepositoryImpl attendenceRepositoryImpl =
      AttendenceRepositoryImpl();
  final DashboardRepositoryImpl dashboardRepositoryImpl =
      DashboardRepositoryImpl();
  List<WeeklyShift> shifts = [];
  WeeklyShift? upcomingShift;
  WeeklyShift? ongoingShift;
  WeeklyShift? nextShift;
  int? hoursWorked;
  int? hoursTotal;
  ShiftActionType actionType = ShiftActionType.clockIn;

  List<Job> jobsList = [];
  bool isLoading = false;
  bool changeStatus =
      LocalStorage.getString(GetXStorageConstants.availability) == '2'
          ? false
          : true;
  String getWorkTime(WeeklyShift shift) {
    final startTime = shift.shiftStart?.toDateString(DateFormats.hhmma) ?? '';
    final endTime = shift.shiftEnd?.toDateString(DateFormats.hhmma) ?? '';
    return '$startTime to $endTime';
  }

  Future<void> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    LocalStorage.setLatitude(position.latitude.toString());
    LocalStorage.setLongitude(position.longitude.toString());
  }

  updateActionType(ShiftActionType to) {
    actionType = to;
  }

  String greeting() {
    var hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    }
    if (hour < 17) {
      return 'Good Afternoon';
    }
    return 'Good Evening';
  }

  updateAvailability(bool to) {
    changeStatus = to;
    update([ControllerBuilders.switchController]);
  }

  bool isUpcomingDateToday() {
    if (upcomingShift?.shiftStart != null) {
      return DateTime.now().isSameDay(upcomingShift!.shiftStart!);
    }
    return false;
  }

  postAttendence(BuildContext context, WeeklyShift shift, String photo) async {
    isLoading = true;
    update([ControllerBuilders.homeController]);
    var data = await attendenceRepositoryImpl.postAttendence(AttendenceRequest(
      jobseekarShiftId: '${shift.id ?? 0}',
      shiftStatus:
          actionType == ShiftActionType.clockIn ? 'checkin' : 'checkout',
      latitude: shift.siteLatitude ?? '',
      longitude: shift.siteLongitude ?? '',
      photo: photo,
    ));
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
          ControllerBuilders.homeController,
        ]);
      }
    }, (r) {
      if ((r.message ?? '').isNotEmpty) {
        CommonAlert.showAlert(
          context: context,
          message: r.message ?? '',
        );
      }
      fetchDashboard(context);
      update([
        ControllerBuilders.homeController,
      ]);
    });
    update([
      ControllerBuilders.homeController,
    ]);
  }

  checkIfUpcomingShiftNotStarted(BuildContext context) {
    if (upcomingShift != null && upcomingShift?.shiftStart != null) {
      final now = DateTime.now();
      final startDate = upcomingShift!.shiftStart!;
      if (now.compareTo(startDate) > 0) {
        CommonAlert.showAlertWithSingleCTAHandler(
            context: context,
            message:
                'Your Today\'s Shift is started please click button to clock In',
            buttonText: 'Okay',
            onTap: () {});
        print("DT1 is after DT2");
      }
    }
  }

  clockOut() {}

  checkIfOngoingShiftNotClockedOut(BuildContext context) {
    if (ongoingShift != null && ongoingShift?.shiftEnd != null) {
      final now = DateTime.now();
      final endDate = ongoingShift!.shiftEnd!;
      if (now.compareTo(endDate) > 0) {
        CommonAlert.showAlertWithSingleCTAHandler(
            context: context,
            message:
                'Your Today\'s Shift has been ended please click button to clock out',
            buttonText: 'Okay',
            onTap: () {});
        print("DT1 is after DT2");
      }
    }
  }

  fetchDashboard(BuildContext context) async {
    isLoading = true;
    var data = await dashboardRepositoryImpl.getDashoard();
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
        update([ControllerBuilders.homeController]);
      }
    }, (r) {
      shifts = r.data?.shiftRequest ?? [];
      upcomingShift = r.data?.upcomingShifts;
      nextShift = r.data?.nextShift;
      ongoingShift = r.data?.ongoingShift;
      hoursWorked = r.data?.hoursWorked;
      hoursTotal = r.data?.totalHours;
      checkIfUpcomingShiftNotStarted(context);
      checkIfOngoingShiftNotClockedOut(context);
      update([ControllerBuilders.homeController]);
    });
    // update([ControllerBuilders.homeController]);
  }

  getHourOngoingWorkedDuration() {
    if (ongoingShift != null &&
        ongoingShift?.jobseekerShiftCheckinDatetime != null) {
      final start = ongoingShift!.jobseekerShiftCheckinDatetime!;
      final now = DateTime.now();
      final workedMins = DateTime(now.year, now.month, now.day, now.hour,
              now.minute, now.second, now.millisecond)
          .difference(DateTime(start.year, start.month, start.day, start.hour,
              start.minute, now.second, now.millisecond))
          .inMinutes;
      final hours = (workedMins ~/ 60);
      final mins = workedMins % 60;
      return '$hours:$mins hrs';
    }
    return '00:00 hrs';
  }

  bool isCheckStartApplicable(WeeklyShift? shift) {
    if (shift != null &&
        shift.shiftStart != null &&
        (upcomingShift != null &&
            (upcomingShift!.status?.toLowerCase().contains('pending') ??
                false))) {
      final days = shift.shiftStart?.calculateDifferenceInMins() ?? 0;
      return days <= 60;
    }
    return false;
  }

  getOngoingProgress(WeeklyShift shift) {
    DateTime shiftDate = shift.jobseekerShiftCheckinDatetime ?? DateTime.now();
    DateTime now = DateTime.now();

    Duration difference = now.difference(shiftDate);
    int minutes = difference.inMinutes;
    final duration = shift.workDuration ?? 0;

    if (minutes < 0 || duration == 0) {
      return 0.0;
    } else {
      return minutes.toDouble() / (duration * 60);
    }
  }

  updateShift(BuildContext context, String status, String shiftId,
      String reason) async {
    isLoading = true;
    update([ControllerBuilders.homeController]);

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
        update([ControllerBuilders.homeController]);
      }
    }, (r) {
      CommonAlert.showAlert(
          context: context,
          message: r.message ?? '',
          onTap: () {
            fetchDashboard(context);
            Get.back();
          });

      update([ControllerBuilders.homeController]);
    });
    update([ControllerBuilders.homeController]);
  }

  updateUpcomingShiftCheckStart(
      BuildContext context, String status, String reason) async {
    if (upcomingShift == null) {
      return;
    }
    final req = ChangeShiftRequest(
        status: status, shiftId: '${upcomingShift!.id}', reason: reason);
    isLoading = true;
    update([ControllerBuilders.homeController]);

    var data = await dashboardRepositoryImpl.changeCheckStart(req);
    isLoading = false;
    update([ControllerBuilders.homeController]);

    data.fold((l) {
      if (l is ServerFailure) {
        CommonAlert.showAlert(
            context: context,
            message: l.message,
            forceAlert: l.type == ExceptionType.logout,
            onTap: () {
              if (l.type == ExceptionType.logout) {
                logoutUser();
              } else {
                changeStatus = !changeStatus;
              }
            });

        update([ControllerBuilders.homeController]);
      }
    }, (r) {
      fetchDashboard(context);
      update([ControllerBuilders.homeController]);
    });
  }

  requestSimilarJobs(BuildContext context) async {
    isLoading = true;
    var data = await jobRepositoryImpl.jobs();
    data.fold((l) {
      if (l is ServerFailure) {
        CommonAlert.showAlert(
            context: context,
            message: l.message,
            forceAlert: true,
            onTap: () {
              if (l.type == ExceptionType.logout) {
                logoutUser();
              }
            });
        isLoading = false;

        update([ControllerBuilders.homeController]);
      }
    }, (r) {
      jobsList.clear();
      jobsList = r.data ?? [];
      isLoading = false;
      update([ControllerBuilders.homeController]);
    });
  }

  void openMap(BuildContext context, WeeklyShift shift) {
    final siteLatitude = shift.siteLatitude ?? '';
    final siteLongitude = shift.siteLongitude ?? '';

    if (siteLatitude.isNotEmpty && siteLongitude.isNotEmpty) {
      double latitude = double.parse(siteLatitude);
      double longitude = double.parse(siteLongitude);
      DirectionLauncher.openMap(
          Coords(latitude, longitude), shift.siteName ?? '', context);
    } else {
      CommonAlert.showAlert(
        context: context,
        message: 'Something went wrong, please try later',
      );
    }
  }
}

class SwitchController extends GetxController {
  bool changeStatus =
      LocalStorage.getString(GetXStorageConstants.availability) == '2'
          ? false
          : true;
  final HomeRepositoryImpl homeRepositoryImpl = HomeRepositoryImpl();

  updateAvailability(bool to) {
    changeStatus = to;
    update([ControllerBuilders.switchController]);
  }

  changeAvailability(BuildContext context, String status, String reason) async {
    final req = AvailabilityRequest(status: status, availabilityReason: reason);
    // isLoading = true;
    // update([
    //   ControllerBuilders.homeController,
    //   ControllerBuilders.profileAvailability
    // ]);
    var data = await homeRepositoryImpl.changeAvailability(req);
    //isLoading = false;
    // update([
    //   ControllerBuilders.homeController,
    //   ControllerBuilders.profileAvailability
    // ]);
    data.fold((l) {
      if (l is ServerFailure) {
        CommonAlert.showAlert(
            context: context,
            message: l.message,
            forceAlert: l.type == ExceptionType.logout,
            onTap: () {
              if (l.type == ExceptionType.logout) {
                logoutUser();
              } else {
                changeStatus = !changeStatus;
              }
            });

        update([
          ControllerBuilders.switchController,
          ControllerBuilders.profileAvailability
        ]);
      }
    }, (r) {
      LocalStorage.setAuthToken(r.data?.token ?? '');
      LocalStorage.writeString(GetXStorageConstants.availability,
          r.data?.employeeType == 2 ? '2' : '1');
    });
  }
}
