import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/jobs/jobcontroller.dart';
import 'package:ozstaff/widgets/no_record_container.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';
import 'package:ozstaff/utils/extensions.dart';

class Jobs extends StatefulWidget {
  const Jobs({super.key});

  @override
  State<Jobs> createState() => _JobsState();
}

class _JobsState extends State<Jobs> {
  final JobController jobController = Get.put(JobController());
  @override
  void initState() {
    jobController.jobs(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      id: ControllerBuilders.jobController,
      init: jobController,
      builder: (controller) {
        final jobs = controller.getaAplicableJobs();
        return OZScaffold(
          appBar: PreferredSize(
              preferredSize: Size.fromHeight(HeightDimensions.h_60),
              child: OzAppBar(title: controller.isAllJob ? 'Jobs' : 'My Jobs')),
          body: Stack(
            children: [
              Column(
                children: [
                  VerticalSpacing(height: HeightDimensions.h_20),
                  OzContainer(
                    margin: EdgeInsets.only(
                        left: WidthDimensions.w_20,
                        right: WidthDimensions.w_20,
                        top: HeightDimensions.h_5,
                        bottom: HeightDimensions.h_5),
                    decoration: BoxDecoration(
                        color: AppColors.borderColorLight,
                        borderRadius: BorderRadius.circular(12)),
                    width: double.infinity,
                    height: HeightDimensions.h_50,
                    child: Row(
                      children: [
                        Expanded(
                            child: GestureDetector(
                          onTap: () {
                            controller.onJob();
                          },
                          child: OzContainer(
                            decoration: BoxDecoration(
                                color: controller.isAllJob
                                    ? AppColors.appColor
                                    : AppColors.borderColorLight,
                                borderRadius: BorderRadius.circular(12)),
                            child: Center(
                              child: OZTextWidget(
                                title: 'Jobs',
                                style: AppTextStyle.themeBoldNormalTextStyle(
                                    fontSize: FontSize.sp_14,
                                    color: controller.isAllJob
                                        ? AppColors.white
                                        : Colors.black),
                              ),
                            ),
                          ),
                        )),
                        Expanded(
                            child: GestureDetector(
                          onTap: () {
                            controller.onApplied();
                          },
                          child: OzContainer(
                            decoration: BoxDecoration(
                                color: controller.appliedJobs
                                    ? AppColors.appColor
                                    : AppColors.borderColorLight,
                                borderRadius: BorderRadius.circular(12)),
                            child: Center(
                              child: OZTextWidget(
                                title: 'Applied Jobs',
                                style: AppTextStyle.themeBoldNormalTextStyle(
                                    fontSize: FontSize.sp_14,
                                    color: controller.appliedJobs
                                        ? AppColors.white
                                        : Colors.black),
                              ),
                            ),
                          ),
                        )),
                      ],
                    ),
                  ),
                  (jobs.isEmpty && !controller.loading)
                      ? Padding(
                          padding: EdgeInsets.only(top: HeightDimensions.h_80),
                          child: SizedBox(
                            height: HeightDimensions.halfDeviceHeight,
                            child: NoRecordContainer(
                              message: controller.isAllJob
                                  ? Constants.emptyOpenJobsErrorMessage
                                  : Constants.emptyAppliedErrorMessage,
                              iconName: controller.isAllJob
                                  ? Images.noJobs
                                  : Images.noAppliedJob,
                            ),
                          ),
                        )
                      : Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: HeightDimensions.h_10,
                                bottom: HeightDimensions.h_10),
                            child: SingleChildScrollView(
                              child: Padding(
                                padding: EdgeInsets.only(
                                    left: WidthDimensions.w_20,
                                    right: WidthDimensions.w_20),
                                child: Column(
                                  children: [
                                    controller.isAllJob
                                        ? ListView.builder(
                                            itemCount: jobs.length,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (c, i) {
                                              final job = jobs[i];
                                              return GestureDetector(
                                                onTap: () => Get.toNamed(
                                                    AppRoutes.jobDetail,
                                                    arguments: {
                                                      'job': job,
                                                    }),
                                                child: OzContainer(
                                                  margin: EdgeInsets.only(
                                                      bottom: HeightDimensions
                                                          .h_10),
                                                  width: double.infinity,
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          WidthDimensions.w_15,
                                                      right:
                                                          WidthDimensions.w_12,
                                                      top:
                                                          HeightDimensions.h_15,
                                                      bottom: HeightDimensions
                                                          .h_15),
                                                  decoration: BoxDecoration(
                                                      color: AppColors
                                                          .borderColorLight,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      border: Border.all(
                                                          color: AppColors
                                                              .lightGrey)),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      OZTextWidget(
                                                          title: job.title ??
                                                              '',
                                                          maxLines: 2,
                                                          style: AppTextStyle
                                                              .themeBoldSixTextStyle(
                                                                  fontSize:
                                                                      FontSize
                                                                          .sp_20,
                                                                  color: AppColors
                                                                      .black)),
                                                      VerticalSpacing(
                                                          height:
                                                              HeightDimensions
                                                                  .h_6),
                                                      OZTextWidget(
                                                          title:
                                                              job.shortDescription ??
                                                                  '',
                                                          maxLines: 5,
                                                          style: AppTextStyle
                                                              .normalTextStyle(
                                                                  FontSize
                                                                      .sp_12,
                                                                  AppColors
                                                                      .black)),
                                                      VerticalSpacing(
                                                          height:
                                                              HeightDimensions
                                                                  .h_15),
                                                      Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          SizedBox(
                                                              height:
                                                                  HeightDimensions
                                                                      .h_15,
                                                              width:
                                                                  HeightDimensions
                                                                      .h_15,
                                                              child: Image
                                                                  .asset(Images
                                                                      .calender)),
                                                          HorizontalSpacing(
                                                              width:
                                                                  WidthDimensions
                                                                      .w_5),
                                                          OZTextWidget(
                                                              title: job.publishDate
                                                                      ?.toDateString(
                                                                          DateFormats
                                                                              .ddMMMWithSpace) ??
                                                                  '',
                                                              style: AppTextStyle
                                                                  .normalTextStyle(
                                                                      FontSize
                                                                          .sp_10,
                                                                      AppColors
                                                                          .black)),
                                                          HorizontalSpacing(
                                                              width:
                                                                  WidthDimensions
                                                                      .w_10),
                                                          OzContainer(
                                                            height:
                                                                HeightDimensions
                                                                    .h_10,
                                                            width: 1,
                                                            decoration: BoxDecoration(
                                                                color: AppColors
                                                                    .black
                                                                    .withOpacity(
                                                                        0.3)),
                                                          ),
                                                          HorizontalSpacing(
                                                              width:
                                                                  WidthDimensions
                                                                      .w_10),
                                                          SizedBox(
                                                              height:
                                                                  HeightDimensions
                                                                      .h_15,
                                                              width:
                                                                  HeightDimensions
                                                                      .h_15,
                                                              child: Image
                                                                  .asset(Images
                                                                      .watch)),
                                                          HorizontalSpacing(
                                                              width:
                                                                  WidthDimensions
                                                                      .w_5),
                                                          Expanded(
                                                            child: OZTextWidget(
                                                                title:
                                                                    job.type ??
                                                                        '',
                                                                maxLines: 2,
                                                                style: AppTextStyle
                                                                    .normalTextStyle(
                                                                        FontSize
                                                                            .sp_10,
                                                                        AppColors
                                                                            .black)),
                                                          ),
                                                          HorizontalSpacing(
                                                              width:
                                                                  WidthDimensions
                                                                      .w_10),
                                                          OzContainer(
                                                            height:
                                                                HeightDimensions
                                                                    .h_10,
                                                            width: 1,
                                                            decoration: BoxDecoration(
                                                                color: AppColors
                                                                    .black
                                                                    .withOpacity(
                                                                        0.3)),
                                                          ),
                                                          HorizontalSpacing(
                                                              width:
                                                                  WidthDimensions
                                                                      .w_10),
                                                          SizedBox(
                                                              height:
                                                                  HeightDimensions
                                                                      .h_15,
                                                              width:
                                                                  HeightDimensions
                                                                      .h_15,
                                                              child: Image
                                                                  .asset(Images
                                                                      .location)),
                                                          HorizontalSpacing(
                                                              width:
                                                                  WidthDimensions
                                                                      .w_5),
                                                          Expanded(
                                                            child: OZTextWidget(
                                                                title:
                                                                    job.locationName ??
                                                                        '',
                                                                maxLines: 2,
                                                                style: AppTextStyle
                                                                    .normalTextStyle(
                                                                        FontSize
                                                                            .sp_10,
                                                                        AppColors
                                                                            .black)),
                                                          ),
                                                        ],
                                                      ),
                                                      VerticalSpacing(
                                                          height:
                                                              HeightDimensions
                                                                  .h_15),
                                                      OZTextWidget(
                                                          title:
                                                              '\$${job.minSalary}-\$${job.maxSalary}/hr',
                                                          style: AppTextStyle
                                                              .themeBoldSevenTextStyle(
                                                                  fontSize:
                                                                      FontSize
                                                                          .sp_18,
                                                                  color: AppColors
                                                                      .black)),
                                                      VerticalSpacing(
                                                          height:
                                                              HeightDimensions
                                                                  .h_8),
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child:
                                                                GestureDetector(
                                                              onTap: () {
                                                                if (job.jobId !=
                                                                    null) {
                                                                  controller.applyJob(
                                                                      context,
                                                                      '${job.jobId!}',
                                                                      0);
                                                                }
                                                              },
                                                              child:
                                                                  OzContainer(
                                                                padding: EdgeInsets.only(
                                                                    top: HeightDimensions
                                                                        .h_13,
                                                                    bottom:
                                                                        HeightDimensions
                                                                            .h_13),
                                                                decoration: BoxDecoration(
                                                                    color: AppColors
                                                                        .appColor,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            12)),
                                                                child: Center(
                                                                  child: OZTextWidget(
                                                                      title:
                                                                          'Apply',
                                                                      style: AppTextStyle.themeBoldNormalTextStyle(
                                                                          fontSize: FontSize
                                                                              .sp_14,
                                                                          color:
                                                                              AppColors.white)),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          HorizontalSpacing(
                                                              width:
                                                                  WidthDimensions
                                                                      .w_5),
                                                          Expanded(
                                                            child:
                                                                GestureDetector(
                                                              onTap: () {
                                                                if (job.jobId !=
                                                                    null) {
                                                                  controller.skipJob(
                                                                      context,
                                                                      job.jobId!);
                                                                  controller.applyJob(
                                                                      context,
                                                                      job.jobId
                                                                          .toString(),
                                                                      2);
                                                                }
                                                              },
                                                              child:
                                                                  OzContainer(
                                                                padding: EdgeInsets.only(
                                                                    top: HeightDimensions
                                                                        .h_12,
                                                                    bottom:
                                                                        HeightDimensions
                                                                            .h_11),
                                                                decoration: BoxDecoration(
                                                                    color: AppColors
                                                                        .appColor
                                                                        .withOpacity(
                                                                            0.1),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            12),
                                                                    border: Border.all(
                                                                        color: AppColors
                                                                            .appColor)),
                                                                child: Center(
                                                                  child: OZTextWidget(
                                                                      title:
                                                                          'Skip',
                                                                      style: AppTextStyle.themeBoldNormalTextStyle(
                                                                          fontSize: FontSize
                                                                              .sp_14,
                                                                          color:
                                                                              AppColors.appColor)),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              );
                                            })
                                        : Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              OZTextWidget(
                                                  title: 'Applied Jobs',
                                                  style: AppTextStyle
                                                      .themeBoldNormalTextStyle(
                                                          fontSize:
                                                              FontSize.sp_15,
                                                          color:
                                                              AppColors.black)),
                                              VerticalSpacing(
                                                  height: HeightDimensions.h_8),
                                              ListView.builder(
                                                  itemCount: jobs.length,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  shrinkWrap: true,
                                                  itemBuilder: (c, i) {
                                                    final job = jobs[i];
                                                    return GestureDetector(
                                                      onTap: () => Get.toNamed(
                                                          AppRoutes.jobDetail,
                                                          arguments: {
                                                            'job': job,
                                                          }),
                                                      child: OzContainer(
                                                        margin: EdgeInsets.only(
                                                            bottom:
                                                                HeightDimensions
                                                                    .h_10),
                                                        width: double.infinity,
                                                        padding: EdgeInsets.only(
                                                            left:
                                                                WidthDimensions
                                                                    .w_15,
                                                            right:
                                                                WidthDimensions
                                                                    .w_12,
                                                            top:
                                                                HeightDimensions
                                                                    .h_15,
                                                            bottom:
                                                                HeightDimensions
                                                                    .h_15),
                                                        decoration: BoxDecoration(
                                                            color: AppColors
                                                                .borderColorLight,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        15),
                                                            border: Border.all(
                                                                color: AppColors
                                                                    .lightGrey)),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            OZTextWidget(
                                                                title:
                                                                    job.title ??
                                                                        '',
                                                                maxLines: 2,
                                                                style: AppTextStyle.themeBoldSixTextStyle(
                                                                    fontSize:
                                                                        FontSize
                                                                            .sp_20,
                                                                    color: AppColors
                                                                        .black)),
                                                            VerticalSpacing(
                                                                height:
                                                                    HeightDimensions
                                                                        .h_6),
                                                            OZTextWidget(
                                                                title:
                                                                    job.shortDescription ??
                                                                        '',
                                                                maxLines: 5,
                                                                style: AppTextStyle
                                                                    .normalTextStyle(
                                                                        FontSize
                                                                            .sp_12,
                                                                        AppColors
                                                                            .black)),
                                                            VerticalSpacing(
                                                                height:
                                                                    HeightDimensions
                                                                        .h_15),
                                                            Row(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                SizedBox(
                                                                    height:
                                                                        HeightDimensions
                                                                            .h_15,
                                                                    width:
                                                                        HeightDimensions
                                                                            .h_15,
                                                                    child: Image
                                                                        .asset(Images
                                                                            .calender)),
                                                                HorizontalSpacing(
                                                                    width:
                                                                        WidthDimensions
                                                                            .w_5),
                                                                OZTextWidget(
                                                                    title: job
                                                                            .publishDate
                                                                            ?.toDateString(DateFormats
                                                                                .ddMMMWithSpace) ??
                                                                        '',
                                                                    style: AppTextStyle.normalTextStyle(
                                                                        FontSize
                                                                            .sp_12,
                                                                        AppColors
                                                                            .black)),
                                                                HorizontalSpacing(
                                                                    width: WidthDimensions
                                                                        .w_10),
                                                                OzContainer(
                                                                  height:
                                                                      HeightDimensions
                                                                          .h_10,
                                                                  width: 1,
                                                                  decoration: BoxDecoration(
                                                                      color: AppColors
                                                                          .black
                                                                          .withOpacity(
                                                                              0.3)),
                                                                ),
                                                                HorizontalSpacing(
                                                                    width: WidthDimensions
                                                                        .w_10),
                                                                SizedBox(
                                                                    height:
                                                                        HeightDimensions
                                                                            .h_15,
                                                                    width:
                                                                        HeightDimensions
                                                                            .h_15,
                                                                    child: Image
                                                                        .asset(Images
                                                                            .watch)),
                                                                HorizontalSpacing(
                                                                    width:
                                                                        WidthDimensions
                                                                            .w_5),
                                                                Expanded(
                                                                  child: OZTextWidget(
                                                                      title:
                                                                          job.type ??
                                                                              '',
                                                                      maxLines:
                                                                          2,
                                                                      style: AppTextStyle.normalTextStyle(
                                                                          FontSize
                                                                              .sp_10,
                                                                          AppColors
                                                                              .black)),
                                                                ),
                                                                HorizontalSpacing(
                                                                    width: WidthDimensions
                                                                        .w_10),
                                                                OzContainer(
                                                                  height:
                                                                      HeightDimensions
                                                                          .h_10,
                                                                  width: 1,
                                                                  decoration: BoxDecoration(
                                                                      color: AppColors
                                                                          .black
                                                                          .withOpacity(
                                                                              0.3)),
                                                                ),
                                                                HorizontalSpacing(
                                                                    width: WidthDimensions
                                                                        .w_10),
                                                                SizedBox(
                                                                    height:
                                                                        HeightDimensions
                                                                            .h_15,
                                                                    width:
                                                                        HeightDimensions
                                                                            .h_15,
                                                                    child: Image
                                                                        .asset(Images
                                                                            .location)),
                                                                HorizontalSpacing(
                                                                    width:
                                                                        WidthDimensions
                                                                            .w_5),
                                                                Expanded(
                                                                  child: OZTextWidget(
                                                                      title:
                                                                          job.locationName ??
                                                                              '',
                                                                      maxLines:
                                                                          2,
                                                                      style: AppTextStyle.normalTextStyle(
                                                                          FontSize
                                                                              .sp_10,
                                                                          AppColors
                                                                              .black)),
                                                                ),
                                                              ],
                                                            ),
                                                            VerticalSpacing(
                                                                height:
                                                                    HeightDimensions
                                                                        .h_15),
                                                            OZTextWidget(
                                                                title:
                                                                    '\$${job.minSalary}-\$${job.maxSalary}/hr',
                                                                style: AppTextStyle.themeBoldSevenTextStyle(
                                                                    fontSize:
                                                                        FontSize
                                                                            .sp_18,
                                                                    color: AppColors
                                                                        .black)),
                                                          ],
                                                        ),
                                                      ),
                                                    );
                                                  }),
                                            ],
                                          )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                ],
              ),
              if (controller.loading) const Center(child: OZActivityIndicator())
            ],
          ),
        );
      },
    );
  }
}
