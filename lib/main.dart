import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/di/di.dart';
import 'package:ozstaff/presentation/getx/app_pages.dart';
import 'package:ozstaff/utils/firebase_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  await Permission.notification.isDenied.then((value) {
    if (value) {
      Permission.notification.request();
    }
  });
  await GetStorage.init();
  await ScreenUtil.ensureScreenSize();
  FirebaseMessaging.onMessageOpenedApp;
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(
          WidthDimensions.defaultWidth, HeightDimensions.deviceHeight),
      minTextAdapt: false,
      ensureScreenSize: true,
      useInheritedMediaQuery: true,
      builder: (BuildContext context, Widget? child) {
        return GetMaterialApp(
          initialBinding: InitialBinding(),
          debugShowCheckedModeBanner: false,
          title: "OZSTAFF",
          initialRoute: AppRoutes.splash,
          getPages: AppPages.list,
        );
      },
    );
  }
}
