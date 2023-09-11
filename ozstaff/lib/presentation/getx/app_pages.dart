import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/presentation/splash/splash_screen.dart';

class AppPages {
  static const Duration duration = Duration(milliseconds: 500);
  static const Transition transition = Transition.cupertino;
  static var list = [
    GetPage(
      transitionDuration: duration,
      transition: transition,
      name: AppRoutes.splashScreen,
      page: () => const SplashScreen(),
    ),
  ];
}