import 'package:flutter/material.dart';
import 'package:ozstaff/constants/appcolors.dart';


class OZScaffold extends StatelessWidget {
  final Widget? body;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final Widget? endDrawer;
  final Color? backgroundColor;
  final Color? safeAreaColor;
  final PreferredSizeWidget? appBar;
  final GlobalKey<ScaffoldState>? scaffoldKey;
  final bool extendBodyBehindAppBar;
  final bool isLoading;
  final Widget? floatingActionButton;

  const OZScaffold(
      {Key? key,
        required this.body,
        this.backgroundColor,
        this.bottomNavigationBar,
        this.drawer,
        this.appBar,
        this.safeAreaColor,
        this.endDrawer,
        this.scaffoldKey,
        this.extendBodyBehindAppBar = false,
        this.isLoading = false,
        this.floatingActionButton})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        endDrawerEnableOpenDragGesture: false,
        drawerEnableOpenDragGesture: false,
        endDrawer: endDrawer,
        extendBodyBehindAppBar: extendBodyBehindAppBar,
        resizeToAvoidBottomInset: true,
        appBar: appBar,
        body: body,
        key: scaffoldKey,
        bottomNavigationBar: bottomNavigationBar,
        drawer: drawer,
        backgroundColor: AppColors.scaffold,
        extendBody: true,
        floatingActionButton: floatingActionButton,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      );
  }
}
