import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';

class CreateTicket extends StatelessWidget {
  const CreateTicket({super.key});

  @override
  Widget build(BuildContext context) {
    return  OZScaffold(
      bottom: false,
      safeArea: AppColors.white,
      appBar: PreferredSize(preferredSize: Size.fromHeight(HeightDimensions.h_50), child: Stack(
        children: [
          const OzAppBar(title: 'Create Payroll Query',backButton: true),
          Positioned(
              top: HeightDimensions.h_13,
              left: WidthDimensions.w_10,
              child: GestureDetector(
                onTap: ()=> Get.back(),
                child: SizedBox(
                    height: HeightDimensions.h_28,
                    width: HeightDimensions.h_28,
                    child: Image.asset(Images.backIcon)),
              )),
        ],
      )),
        body: Column());
  }
}
