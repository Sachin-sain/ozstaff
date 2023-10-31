import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_textFormField.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class Ticket extends StatelessWidget {
  const Ticket({super.key});

  @override
  Widget build(BuildContext context) {
    return OZScaffold(
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(HeightDimensions.h_60),
            child: const OzAppBar(title: 'All Tickets')),
        body: Padding(
          padding: EdgeInsets.only(
              left: WidthDimensions.w_15, right: WidthDimensions.w_15),
          child: Column(
            children: [
              VerticalSpacing(height: HeightDimensions.h_20),
              OzTextLabelField(
                  prefixIcon: Image.asset(Images.search, scale: 3),
                  hintText: 'Search',
                  color: AppColors.borderColorLight),
              Expanded(
                  child: ListView.builder(
                      itemCount: 3,
                      itemBuilder: (c, i) {
                        return OzContainer(
                          padding: EdgeInsets.symmetric(
                              horizontal: WidthDimensions.w_10,
                              vertical: HeightDimensions.h_10),
                          margin: EdgeInsets.only(top: HeightDimensions.h_15),
                          width: double.infinity,
                          decoration: BoxDecoration(
                              color: AppColors.borderColorLight,
                              border: Border.all(color: AppColors.borderColor),
                              borderRadius: BorderRadius.circular(20)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  OZTextWidget(
                                      title: 'Testing',
                                      style:
                                          AppTextStyle.themeBoldNormalTextStyle(
                                              fontSize: FontSize.sp_20)),
                                  OzContainer(
                                    padding: EdgeInsets.only(
                                        top: HeightDimensions.h_3,
                                        bottom: HeightDimensions.h_3,
                                        left: WidthDimensions.w_10,
                                        right: WidthDimensions.w_10),
                                    decoration: BoxDecoration(
                                        color: AppColors.appColor,
                                        borderRadius: BorderRadius.circular(6)),
                                    child: Center(
                                      child: OZTextWidget(
                                          title: 'Tuesday 18 Jul 2023',
                                          style: AppTextStyle.normalTextStyle(
                                              FontSize.sp_9, AppColors.white)),
                                    ),
                                  )
                                ],
                              ),
                              VerticalSpacing(height: HeightDimensions.h_10),
                              OZTextWidget(
                                  title: 'Testing',
                                  style: AppTextStyle.normalTextStyle(
                                      FontSize.sp_10, AppColors.black)),
                              VerticalSpacing(height: HeightDimensions.h_10),
                              OZTextWidget(
                                  title: 'Status: Awaiting agent response',
                                  style: AppTextStyle.themeBoldNormalTextStyle(
                                      fontSize: FontSize.sp_12)),
                              OZTextWidget(
                                  title: 'Test@gmail.com',
                                  style: AppTextStyle.normalTextStyle(
                                      FontSize.sp_12, AppColors.black)),
                              VerticalSpacing(height: HeightDimensions.h_10),
                            ],
                          ),
                        );
                      })),
              VerticalSpacing(height: HeightDimensions.h_20),
              OzTextButton(
                title: "Raise Payroll Query",
                margin: EdgeInsets.zero,
                buttonColor: AppColors.appColor,
                fontSize: FontSize.sp_16,
                onTap: () => Get.toNamed(AppRoutes.createTicket),
              ),
              VerticalSpacing(height: HeightDimensions.h_10),
            ],
          ),
        ));
  }
}
