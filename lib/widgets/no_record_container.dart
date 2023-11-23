import 'package:flutter/material.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';

class NoRecordContainer extends StatelessWidget {
  final String message;
  final String iconName;

  const NoRecordContainer(
      {super.key, required this.message, required this.iconName});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Container(
      color: Colors.transparent,
      height: size.height,
      width: size.width,
      child: Center(
        child: Column(
          children: [
            const Spacer(),
            const Spacer(),
            SizedBox(
              width: HeightDimensions.h_165,
              child: Image.asset(
                iconName,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: WidthDimensions.w_30,
                top: HeightDimensions.h_10,
                right: WidthDimensions.w_30,
              ),
              child: Text(
                message,
                style: AppTextStyle.themeNormalLightTextStyle(
                  fontSize: FontSize.sp_12,
                ).copyWith(color: AppColors.blackLight),
                textAlign: TextAlign.center,
              ),
            ),
            const Spacer(),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
