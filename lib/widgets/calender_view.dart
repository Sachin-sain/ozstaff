import 'package:flutter/material.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/widgets/oz_container.dart';

class CalenderView extends StatelessWidget {
  const CalenderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: HeightDimensions.h_20),
      height: 200,
      decoration: const BoxDecoration(
          color: AppColors.appColor,
          borderRadius: BorderRadius.all(Radius.circular(12))),
      child: Padding(
        padding: EdgeInsets.only(
            left: WidthDimensions.w_15,
            right: WidthDimensions.w_40,
            top: HeightDimensions.h_30),
        child: Column(
          children: [
            Row(
              children: [Text('JULY'), Spacer(), Icon(Icons.calendar_month)],
            ),
            Row(
              children: [
                DayWidget(),
                DayWidget(),
                DayWidget(),
                DayWidget(),
                DayWidget(),
                DayWidget(),
                DayWidget(),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class DayWidget extends StatelessWidget {
  const DayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: HeightDimensions.h_10),
      child: Column(children: [
        Padding(
          padding: EdgeInsets.symmetric(
              horizontal: WidthDimensions.w_12,
              vertical: HeightDimensions.h_10),
          child: Text('M'),
        ),
        Text('9')
      ]),
    );
  }
}
