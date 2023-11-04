import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/presentation/attendence_punch/attendance_punch.dart';
import 'package:ozstaff/presentation/auth/forgot_password/forgot_controller.dart';
import 'package:ozstaff/presentation/auth/forgot_password/forgot_password_screen.dart';
import 'package:ozstaff/presentation/auth/login/login.dart';
import 'package:ozstaff/presentation/auth/login/login_controller.dart';
import 'package:ozstaff/presentation/auth/otp/otp_controller.dart';
import 'package:ozstaff/presentation/auth/otp/otp_screen.dart';
import 'package:ozstaff/presentation/dashboard/dashboard.dart';
import 'package:ozstaff/presentation/face_punch/face_controller.dart';
import 'package:ozstaff/presentation/face_punch/face_punch.dart';
import 'package:ozstaff/presentation/job_detail/job_detail.dart';
import 'package:ozstaff/presentation/notification/notification.dart';
import 'package:ozstaff/presentation/notification/notification_controller.dart';
import 'package:ozstaff/presentation/profile/profile.dart';
import 'package:ozstaff/presentation/profile/profile_controller.dart';
import 'package:ozstaff/presentation/profile/view_profile.dart';
import 'package:ozstaff/presentation/shift/shift_detail.dart';
import 'package:ozstaff/presentation/splash/splash_screen.dart';
import 'package:ozstaff/presentation/ticket/create_ticket.dart';
import 'package:ozstaff/presentation/ticket/ticket_controller.dart';
import 'package:ozstaff/widgets/onboarding_screen.dart';

class AppPages {
  static const Duration duration = Duration(milliseconds: 500);
  static const Transition transition = Transition.cupertino;
  static var list = [
    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.onBoarding,
      page: () => const OnBoardingScreenWidget(),
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.login,
      page: () => const Login(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LoginController>(() => LoginController());
      })
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.forgot,
      page: () => const ForgotPassword(),
        binding: BindingsBuilder(() {
          Get.lazyPut<ForgotPasswordController>(() => ForgotPasswordController());
        })
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.otp,
      page: () => const OtpScreen(),
        binding: BindingsBuilder(() {
          Get.lazyPut<OtpController>(() => OtpController());
        })
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.dashBoard,
      page: () =>  DashBoard(),
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.notification,
      page: () =>  const Notification(),
        binding: BindingsBuilder(() {
          Get.lazyPut<NotificationController>(() => NotificationController());
        })
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.profile,
      page: () =>  const Profile(),
        binding: BindingsBuilder(() {
          Get.lazyPut<ProfileController>(() => ProfileController());
        })
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.viewProfile,
      page: () =>  const ViewProfile(),
        binding: BindingsBuilder(() {
          Get.lazyPut<ProfileController>(() => ProfileController());
        })
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.createTicket,
      page: () =>  const CreateTicket(),
        binding: BindingsBuilder(() {
          Get.lazyPut<TicketController>(() => TicketController());
        })
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.jobDetail,
      page: () =>  const JobDetails(),
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.shiftDetail,
      page: () =>  const ShiftDetail(),
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.splash,
      page: () =>  const SplashScreen(),
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.facePunch,
      page: () =>  const FacePunch(),
        binding: BindingsBuilder(() {
          Get.lazyPut<FaceController>(() => FaceController());
        })
    ),

    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.attendancePunch,
      page: () =>  const AttendancePunch(),
    ),

  ];
}