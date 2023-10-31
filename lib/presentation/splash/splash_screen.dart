import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    _loadWidget();
    super.initState();
  }

  _loadWidget() async {
    var duration = const Duration(seconds: 3);
    return Timer(duration, () {
      if (LocalStorage.getBool(GetXStorageConstants.isUserLogged) == true) {
        Get.toNamed(AppRoutes.dashBoard);
      } else {
        LocalStorage.getBool(GetXStorageConstants.onBoarding) == true
            ? Get.toNamed(AppRoutes.login)
            : Get.toNamed(AppRoutes.onBoarding);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return OZScaffold(
      top: false,
      bottom: false,
      body: OzContainer(
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(color: AppColors.white),
        child: Column(
          children: [
            Row(
              children: [
                const Spacer(),
                Image.asset(
                  Images.splash_top,
                  width: MediaQuery.of(context).size.width / 2,
                ),
              ],
            ),
            const Spacer(),
            const Spacer(),
            SizedBox(
                height: HeightDimensions.h_200,
                width: WidthDimensions.w_250,
                child: Image.asset(Images.ozStaff)),
            const Spacer(),
            Row(
              children: [
                Image.asset(
                  Images.splashBottom,
                  width: MediaQuery.of(context).size.width / 2,
                ),
                const Spacer()
              ],
            )
          ],
        ),
      ),
    );
  }
}
