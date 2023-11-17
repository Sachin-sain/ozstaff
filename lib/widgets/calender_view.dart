import 'package:flutter/material.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/remote/models/response/weekly_shift_response.dart';
import 'package:ozstaff/utils/extensions.dart';

class CalenderView extends StatefulWidget {
  final int hoursWorked;
  final int totalHours;

  final WeeklyShift shift;

  const CalenderView(
      {super.key,
      required this.shift,
      required this.hoursWorked,
      required this.totalHours});

  @override
  State<CalenderView> createState() => _CalenderViewState();
}

class _CalenderViewState extends State<CalenderView> {
  double progress() {
    return widget.totalHours == 0
        ? 0
        : widget.hoursWorked.toDouble() / widget.totalHours.toDouble();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    DateTime today = DateTime.now();
    DateTime firstDayOfTheweek =
        today.subtract(Duration(days: today.weekday - 1));

    return Container(
      margin: EdgeInsets.only(top: HeightDimensions.h_8),
      decoration: BoxDecoration(
          color: AppColors.borderColorLight,
          border: Border.all(color: AppColors.lightGrey),
          borderRadius: const BorderRadius.all(Radius.circular(12))),
      child: Padding(
        padding: EdgeInsets.only(
            left: WidthDimensions.w_15, top: HeightDimensions.h_20),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  DateTime.now().toDateString(DateFormats.month).toUpperCase(),
                  style: AppTextStyle.themeBoldNormalTextStyle(
                    fontSize: FontSize.sp_14,
                  ).copyWith(color: AppColors.blackButton),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 40),
                  child: SizedBox(
                    height: HeightDimensions.h_13,
                    child: Image.asset(Images.calenderGreen),
                  ),
                )
              ],
            ),
            Row(
              children: [
                DayWidget(
                  date: firstDayOfTheweek,
                  currentDate: today,
                ),
                DayWidget(
                  date: firstDayOfTheweek.add(const Duration(days: 1)),
                  currentDate: today,
                  position: Position.middle,
                ),
                DayWidget(
                  date: firstDayOfTheweek.add(const Duration(days: 2)),
                  currentDate: today,
                  position: Position.middle,
                ),
                DayWidget(
                  date: firstDayOfTheweek.add(const Duration(days: 3)),
                  currentDate: today,
                  position: Position.middle,
                ),
                DayWidget(
                  date: firstDayOfTheweek.add(const Duration(days: 4)),
                  currentDate: today,
                  position: Position.middle,
                ),
                DayWidget(
                  date: firstDayOfTheweek.add(const Duration(days: 5)),
                  currentDate: today,
                  position: Position.middle,
                ),
                DayWidget(
                  date: firstDayOfTheweek.add(const Duration(days: 6)),
                  currentDate: today,
                  position: Position.last,
                ),
              ],
            ),
            Container(
              decoration: const BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.all(Radius.circular(
                        13) //                 <--- border radius here
                    ),
              ),
              margin: const EdgeInsets.only(right: 15, bottom: 15),
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Hours Worked',
                        style: AppTextStyle.themeDarkInterTextStyle(
                          fontSize: FontSize.sp_10,
                        ).copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w500),
                      ),
                      const Spacer(),
                      Text(
                        'Total Hours',
                        style: AppTextStyle.themeDarkInterTextStyle(
                          fontSize: FontSize.sp_9,
                        ).copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: HeightDimensions.h_10,
                  ),
                  Stack(
                    children: [
                      SizedBox(
                        height: HeightDimensions.h_15,
                        child: ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          child: LinearProgressIndicator(
                            value: progress(),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.appColor),
                            backgroundColor: AppColors.white,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: HeightDimensions.h_15,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '${widget.hoursWorked} hr',
                              style: AppTextStyle.themeDarkInterTextStyle(
                                fontSize: FontSize.sp_8,
                              ).copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w500),
                            ),
                            Text(
                              '${widget.totalHours} hr',
                              style: AppTextStyle.themeDarkInterTextStyle(
                                fontSize: FontSize.sp_8,
                              ).copyWith(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

enum Position { first, middle, last }

class DayWidget extends StatelessWidget {
  final Position position;
  final DateTime currentDate;
  final DateTime date;

  const DayWidget({
    super.key,
    required this.date,
    required this.currentDate,
    this.position = Position.first,
  });
  bool isSameDay() => date.day == currentDate.day;
  bool isPreviousDay() => date.day <= currentDate.day;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: HeightDimensions.h_12),
      child: Container(
        decoration: BoxDecoration(
          color:
              isPreviousDay() ? AppColors.lightBackground : Colors.transparent,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(isSameDay() ? 13 : 0),
              bottomRight: Radius.circular(isSameDay() ? 13 : 0),
              topLeft: Radius.circular(position == Position.first ? 13 : 0),
              bottomLeft: Radius.circular(position == Position.first
                  ? 13
                  : 0) //                 <--- border radius here
              ),
        ),
        child: Container(
          margin: EdgeInsets.only(
              left: position == Position.first
                  ? HeightDimensions.h_6
                  : HeightDimensions.h_12),
          padding: EdgeInsets.symmetric(
              vertical: HeightDimensions.h_10, horizontal: WidthDimensions.w_7),
          decoration: BoxDecoration(
            color: isSameDay() ? AppColors.appColor : Colors.transparent,
            borderRadius: const BorderRadius.all(
                Radius.circular(13) //                 <--- border radius here
                ),
          ),
          child: Column(children: [
            Padding(
              padding: EdgeInsets.only(bottom: HeightDimensions.h_6),
              child: Text(
                date.toDateString(DateFormats.eeeee).firstCharOnly(),
                style: AppTextStyle.themeDarkInterTextStyle(
                  fontSize: FontSize.sp_10,
                ).copyWith(
                    color:
                        isSameDay() ? AppColors.white : AppColors.blackButton,
                    fontWeight: FontWeight.w500),
              ),
            ),
            Text(
              '${date.day}',
              style: AppTextStyle.themeNormaInterTextStyle(
                fontSize: FontSize.sp_9,
              ).copyWith(
                  color: isSameDay() ? AppColors.white : AppColors.blackButton),
            )
          ]),
        ),
      ),
    );
  }
}
