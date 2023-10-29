import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/chat/chat.dart';
import 'package:ozstaff/presentation/home/homepage.dart';
import 'package:ozstaff/presentation/jobs/jobs.dart';
import 'package:ozstaff/presentation/shift/shift.dart';
import 'package:ozstaff/presentation/ticket/ticket.dart';
import 'package:ozstaff/widgets/navbar.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import '../../datasource/remote/models/response/otp_response.dart';

class DashBoard extends StatefulWidget {
  int index;
  DashBoard({Key? key, this.index = 0}) : super(key: key);

  @override
  State<DashBoard> createState() => _DashBoardState();
}

class _DashBoardState extends State<DashBoard> {
  List<AvailabilityReason>? reason;
  List<Widget> pages = [];

  @override
  void initState() {
    // reason = Get.arguments['reason'];
    reason = [
      AvailabilityReason(reasonName: 'Personal Reasons'),
      AvailabilityReason(reasonName: 'Not Well'),
      AvailabilityReason(reasonName: 'Other'),
      AvailabilityReason(reasonName: 'working elsewhere'),
      AvailabilityReason(reasonName: 'working outside Ozstaff')
    ];
    pages = [
      HomePage(reason: reason),
      const Jobs(),
      const Shift(),
      const Ticket(),
      const Chat()
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: OZScaffold(
          safeArea: widget.index == 0 ? AppColors.scaffold : AppColors.white,
          bottom: false,
          body: pages[widget.index],
          bottomNavigationBar: OzBottomBar(
            currentIndex: widget.index,
            backgroundColor: AppColors.blackButton,
            onTap: (i) {
              setState(() {
                widget.index = i;
              });
            },
            items: [
              BottomBarItem(
                activeIcon: SizedBox(
                    height: HeightDimensions.h_20,
                    width: HeightDimensions.h_20,
                    child: Image.asset(Images.home, color: AppColors.white)),
                icon: SizedBox(
                    height: HeightDimensions.h_20,
                    width: HeightDimensions.h_20,
                    child: Image.asset(Images.home)),
                title: OZTextWidget(
                  title: "Home",
                  style: AppTextStyle.themeBoldNormalTextStyle(
                      fontSize: FontSize.sp_15, color: AppColors.white),
                ),
              ),
              BottomBarItem(
                activeIcon: SizedBox(
                    height: HeightDimensions.h_20,
                    width: HeightDimensions.h_20,
                    child: Image.asset(Images.job, color: AppColors.white)),
                icon: SizedBox(
                    height: HeightDimensions.h_20,
                    width: HeightDimensions.h_20,
                    child: Image.asset(Images.job)),
                title: OZTextWidget(
                  title: "Jobs",
                  style: AppTextStyle.themeBoldNormalTextStyle(
                      fontSize: FontSize.sp_15, color: AppColors.white),
                ),
              ),
              BottomBarItem(
                activeIcon: SizedBox(
                    height: HeightDimensions.h_20,
                    width: HeightDimensions.h_20,
                    child: Image.asset(
                      Images.shift,
                      color: AppColors.white,
                    )),
                icon: SizedBox(
                    height: HeightDimensions.h_20,
                    width: HeightDimensions.h_20,
                    child: Image.asset(Images.shift)),
                title: OZTextWidget(
                  title: "Shift",
                  style: AppTextStyle.themeBoldNormalTextStyle(
                      fontSize: FontSize.sp_15, color: AppColors.white),
                ),
              ),
              BottomBarItem(
                activeIcon: SizedBox(
                    height: HeightDimensions.h_20,
                    width: HeightDimensions.h_20,
                    child: Image.asset(Images.ticket, color: AppColors.white)),
                icon: SizedBox(
                    height: HeightDimensions.h_20,
                    width: HeightDimensions.h_20,
                    child: Image.asset(Images.ticket)),
                title: OZTextWidget(
                  title: "Ticket",
                  style: AppTextStyle.themeBoldNormalTextStyle(
                      fontSize: FontSize.sp_15, color: AppColors.white),
                ),
              ),
              BottomBarItem(
                activeIcon: SizedBox(
                    height: HeightDimensions.h_20,
                    width: HeightDimensions.h_20,
                    child: Image.asset(
                      Images.chat,
                      color: AppColors.white,
                    )),
                icon: SizedBox(
                    height: HeightDimensions.h_20,
                    width: HeightDimensions.h_20,
                    child: Image.asset(Images.chat)),
                title: OZTextWidget(
                  title: "Chat",
                  style: AppTextStyle.themeBoldNormalTextStyle(
                      fontSize: FontSize.sp_15, color: AppColors.white),
                ),
              ),
            ],
          )),
    );
  }
}

Widget? callPage(int i, {List<AvailabilityReason>? reason}) {
  switch (i) {
    case 0:
      return HomePage(reason: reason);

    case 1:
      return const Jobs();

    case 2:
      return const Shift();

    case 3:
      return const Ticket();

    case 4:
      return const Chat();

    default:
      return const HomePage();
  }
}
