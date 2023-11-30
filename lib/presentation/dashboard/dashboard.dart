import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/chat/chat.dart';
import 'package:ozstaff/presentation/chat/chat_controller.dart';
import 'package:ozstaff/presentation/home/homepage.dart';
import 'package:ozstaff/presentation/jobs/jobs.dart';
import 'package:ozstaff/presentation/shift/shift.dart';
import 'package:ozstaff/presentation/ticket/ticket.dart';
import 'package:ozstaff/widgets/navbar.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';

class DashBoard extends StatefulWidget {
  int index;
  DashBoard({Key? key, this.index = 0}) : super(key: key);

  @override
  State<DashBoard> createState() => _DashBoardState();
}

class _DashBoardState extends State<DashBoard> with WidgetsBindingObserver {
  List<Widget> pages = [];
  int selectedIndex = 0;
  final ChatController chatController = Get.put(ChatController());

  @override
  void initState() {
    selectedIndex = widget.index;
    chatController.loadAllMessages();
    WidgetsBinding.instance.addObserver(this);
    pages = [
      const HomePage(),
      const Jobs(),
      const Shift(),
      const TicketScreen(),
      const Chat()
    ];
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: OZScaffold(
          safeArea: selectedIndex == 0 ? AppColors.scaffold : AppColors.white,
          bottom: false,
          body: pages[selectedIndex],
          bottomNavigationBar: OzBottomBar(
            currentIndex: selectedIndex,
            backgroundColor: AppColors.blackButton,
            onTap: (i) {
              setState(() {
                selectedIndex = i;
              });
            },
            items: [
              BottomBarItem(
                activeIcon: SizedBox(
                    height: 20,
                    width: 20,
                    child: Image.asset(Images.home, color: AppColors.white)),
                icon: SizedBox(
                    height: 20, width: 20, child: Image.asset(Images.home)),
                title: OZTextWidget(
                  title: "Home",
                  style: AppTextStyle.themeBoldNormalTextStyle(
                      fontSize: FontSize.sp_13, color: AppColors.white),
                ),
              ),
              BottomBarItem(
                activeIcon: SizedBox(
                    height: 20,
                    width: 20,
                    child: Image.asset(Images.job, color: AppColors.white)),
                icon: SizedBox(
                    height: 20, width: 20, child: Image.asset(Images.job)),
                title: OZTextWidget(
                  title: "Jobs",
                  style: AppTextStyle.themeBoldNormalTextStyle(
                      fontSize: FontSize.sp_13, color: AppColors.white),
                ),
              ),
              BottomBarItem(
                activeIcon: SizedBox(
                    height: 20,
                    width: 20,
                    child: Image.asset(
                      Images.shift,
                      color: AppColors.white,
                    )),
                icon: SizedBox(
                    height: 20, width: 20, child: Image.asset(Images.shift)),
                title: OZTextWidget(
                  title: "Shift",
                  style: AppTextStyle.themeBoldNormalTextStyle(
                      fontSize: FontSize.sp_13, color: AppColors.white),
                ),
              ),
              BottomBarItem(
                activeIcon: SizedBox(
                    height: 20,
                    width: 20,
                    child: Image.asset(Images.ticket, color: AppColors.white)),
                icon: SizedBox(
                    height: 20, width: 20, child: Image.asset(Images.ticket)),
                title: OZTextWidget(
                  title: "Ticket",
                  style: AppTextStyle.themeBoldNormalTextStyle(
                      fontSize: FontSize.sp_13, color: AppColors.white),
                ),
              ),
              BottomBarItem(
                activeIcon: SizedBox(
                    height: 20,
                    width: 20,
                    child: Stack(children: [
                      Image.asset(
                        Images.chat,
                        color: AppColors.white,
                      ),
                      Positioned(
                        right: 1,
                        top: 1,
                        child: Container(
                          height: 4,
                          width: 4,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      )
                    ])),
                icon: SizedBox(
                  height: 20,
                  width: 20,
                  child: Stack(children: [
                    Image.asset(Images.chat),
                    Positioned(
                      right: 1,
                      top: 1,
                      child: Container(
                        height: 4,
                        width: 4,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    )
                  ]),
                ),
                title: OZTextWidget(
                  title: "Chat",
                  style: AppTextStyle.themeBoldNormalTextStyle(
                      fontSize: FontSize.sp_13, color: AppColors.white),
                ),
              ),
            ],
          )),
    );
  }
}

Widget? callPage(int i) {
  switch (i) {
    case 0:
      return const HomePage();

    case 1:
      return const Jobs();

    case 2:
      return const Shift();

    case 3:
      return const TicketScreen();

    case 4:
      return const Chat();

    default:
      return const HomePage();
  }
}
