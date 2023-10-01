import 'package:flutter/material.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class OzStaffDialog extends StatelessWidget {
  const OzStaffDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape:  RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(HeightDimensions.h_15))),
      contentPadding:  EdgeInsets.only(top: HeightDimensions.h_10,left: WidthDimensions.w_20,right: WidthDimensions.w_10,bottom: HeightDimensions.h_10),
      content: SizedBox(
        width: WidthDimensions.w_300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            GestureDetector(
              onTap: ()=> Navigator.of(context).pop(),
              child: Align(
                alignment: Alignment.topRight,
                child: SizedBox(
                  height: HeightDimensions.h_50,
                  width: HeightDimensions.h_50,
                  child: Image.asset(Images.closeIcon),
                ),
              ),
            ),
           VerticalSpacing(height: HeightDimensions.h_15),
           Flexible(
             child: Padding(
               padding: EdgeInsets.only(right: WidthDimensions.w_15),
               child: OZTextWidget(textAlign: TextAlign.center,textOverflow: TextOverflow.visible,title: 'You have been assigned to new roster, please click on view to\ncheck', style: AppTextStyle.themeBoldNormalTextStyle(
                 fontSize: FontSize.sp_14
               )),
             ),
           ),
            VerticalSpacing(height: HeightDimensions.h_25),
             Padding(
               padding: EdgeInsets.only(right: WidthDimensions.w_15),
               child: OzTextButton(title: 'view',margin: EdgeInsets.zero,buttonColor: AppColors.appColor,height: HeightDimensions.h_45),
             )
          ],
        ),
      ),
    );
  }
}
