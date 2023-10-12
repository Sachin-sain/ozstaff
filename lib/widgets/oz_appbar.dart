import 'package:flutter/material.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';

class OzAppBar extends StatelessWidget {
  final String title;
  final bool backButton;
  const OzAppBar({super.key,required this.title,this.backButton = false});

  @override
  Widget build(BuildContext context) {
    return  OzContainer(
      height: HeightDimensions.h_50,
      decoration: const BoxDecoration(
        color: AppColors.white,
      ),
      child: Center(child: OZTextWidget(title: title, style: AppTextStyle.themeBoldNormalTextStyle(fontSize: FontSize.sp_18),)),
    );
  }
}
