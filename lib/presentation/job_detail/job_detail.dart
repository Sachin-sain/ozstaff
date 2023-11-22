import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/remote/models/response/jobs_response.dart';
import 'package:ozstaff/presentation/job_detail/job_details_controller.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';
import 'package:flutter_html/flutter_html.dart' as flutter_html;

class JobDetails extends StatefulWidget {
  const JobDetails({super.key});

  @override
  State<JobDetails> createState() => _JobDetailsState();
}

class _JobDetailsState extends State<JobDetails> {
  Job? job;
  final detailsController = Get.put(JobDetailsController());
  @override
  void initState() {
    job = Get.arguments['job'];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isAlreadyJobApplied = detailsController.isJobApplied(job);
    final currentJob = detailsController.getCurrentJob();
    return GetBuilder(
        id: ControllerBuilders.jobDetailsController,
        init: detailsController,
        builder: (controller) {
          return OZScaffold(
            safeArea: AppColors.white,
            appBar: PreferredSize(
                preferredSize: Size.fromHeight(HeightDimensions.h_50),
                child: Stack(
                  children: [
                    const OzAppBar(title: 'Job Detail', backButton: true),
                    Positioned(
                        top: HeightDimensions.h_13,
                        left: WidthDimensions.w_10,
                        child: GestureDetector(
                          onTap: () => Get.back(),
                          child: SizedBox(
                              height: HeightDimensions.h_28,
                              width: HeightDimensions.h_28,
                              child: Image.asset(Images.backIcon)),
                        )),
                  ],
                )),
            body: currentJob != null
                ? Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            left: WidthDimensions.w_15,
                            right: WidthDimensions.w_15,
                            bottom: isAlreadyJobApplied
                                ? HeightDimensions.h_10
                                : HeightDimensions.h_60),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              VerticalSpacing(height: HeightDimensions.h_20),
                              OZTextWidget(
                                  title: currentJob.title ?? '',
                                  maxLines: 3,
                                  style: AppTextStyle.themeBoldNormalTextStyle(
                                    fontSize: FontSize.sp_20,
                                  )),
                              OzContainer(
                                padding: EdgeInsets.only(
                                  top: HeightDimensions.h_12,
                                  bottom: HeightDimensions.h_12,
                                  left: WidthDimensions.w_5,
                                  right: WidthDimensions.w_5,
                                ),
                                margin:
                                    EdgeInsets.only(top: HeightDimensions.h_15),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    color: AppColors.appColor,
                                    borderRadius: BorderRadius.circular(
                                        HeightDimensions.h_13)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                              height: HeightDimensions.h_20,
                                              width: HeightDimensions.h_20,
                                              child:
                                                  Image.asset(Images.dollar)),
                                          VerticalSpacing(
                                              height: HeightDimensions.h_5),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: WidthDimensions.w_5,
                                            ),
                                            child: OZTextWidget(
                                                title:
                                                    '\$${currentJob.minSalary}-\$${currentJob.maxSalary}',
                                                //maxLines: 2,
                                                style: AppTextStyle
                                                    .themeBoldNormalTextStyle(
                                                        fontSize:
                                                            FontSize.sp_10,
                                                        color:
                                                            AppColors.white)),
                                          )
                                        ],
                                      ),
                                    ),
                                    OzContainer(
                                      height: HeightDimensions.h_35,
                                      width: 1,
                                      decoration: const BoxDecoration(
                                          color: AppColors.white),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                              height: HeightDimensions.h_20,
                                              width: HeightDimensions.h_20,
                                              child: Image.asset(
                                                  Images.clockWhite)),
                                          VerticalSpacing(
                                              height: HeightDimensions.h_5),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: WidthDimensions.w_5,
                                            ),
                                            child: OZTextWidget(
                                                title: currentJob.type ?? '',
                                                textAlign: TextAlign.center,
                                                // maxLines: 2,
                                                style: AppTextStyle
                                                    .themeBoldNormalTextStyle(
                                                        fontSize:
                                                            FontSize.sp_10,
                                                        color:
                                                            AppColors.white)),
                                          )
                                        ],
                                      ),
                                    ),
                                    OzContainer(
                                      height: HeightDimensions.h_35,
                                      width: 1,
                                      decoration: const BoxDecoration(
                                          color: AppColors.white),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                              height: HeightDimensions.h_20,
                                              width: HeightDimensions.h_20,
                                              child: Image.asset(
                                                  Images.locationWhite)),
                                          VerticalSpacing(
                                              height: HeightDimensions.h_5),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: WidthDimensions.w_5,
                                            ),
                                            child: OZTextWidget(
                                                title:
                                                    currentJob.locationName ??
                                                        '',
                                                textAlign: TextAlign.center,
                                                style: AppTextStyle
                                                    .themeBoldNormalTextStyle(
                                                        fontSize:
                                                            FontSize.sp_10,
                                                        color:
                                                            AppColors.white)),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              VerticalSpacing(height: HeightDimensions.h_20),
                              OZTextWidget(
                                  title: 'Description',
                                  style: AppTextStyle.themeBoldNormalTextStyle(
                                      fontSize: FontSize.sp_16)),

                              VerticalSpacing(height: HeightDimensions.h_10),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: WidthDimensions.w_6),
                                child: OZTextWidget(
                                  textOverflow: TextOverflow.visible,
                                  title:
                                      controller.curretJob?.shortDescription ??
                                          '',
                                  style: AppTextStyle.normalLightTextStyle(
                                      FontSize.sp_12, AppColors.blackLight),
                                ),
                              ),

                              // buildRow('Freezer and chiller environments'),
                              // VerticalSpacing(height: HeightDimensions.h_4),
                              // buildRow(
                              //     'Consistent on-going work on day and afternoon shift with overtime'),
                              // VerticalSpacing(height: HeightDimensions.h_4),
                              // buildRow(
                              //     'Industry leading fully automated workplace'),
                              VerticalSpacing(height: HeightDimensions.h_15),
                              OZTextWidget(
                                  title: 'Job Description',
                                  style: AppTextStyle.themeBoldNormalTextStyle(
                                      fontSize: FontSize.sp_16)),
                              VerticalSpacing(height: HeightDimensions.h_5),
                              flutter_html.Html(
                                data: currentJob.description ?? '',
                                style: {
                                  '#': flutter_html.Style(
                                    color:
                                        AppColors.blackLight.withOpacity(0.8),
                                  ),
                                },
                              )
                              // Flexible(
                              //     child: OZTextWidget(
                              //         textOverflow: TextOverflow.visible,
                              //         title:
                              //             job,
                              //         style: AppTextStyle.normalLightTextStyle(
                              //             FontSize.sp_12, AppColors.blackLight))),
                            ],
                          ),
                        ),
                      ),
                      if (controller.loading)
                        const Center(
                          child: OZActivityIndicator(),
                        )
                    ],
                  )
                : const OzContainer(),
            bottomNavigationBar: !isAlreadyJobApplied
                ? Padding(
                    padding: EdgeInsets.only(
                        left: WidthDimensions.w_15,
                        right: WidthDimensions.w_15,
                        top: HeightDimensions.h_15),
                    child: OzContainer(
                      padding: EdgeInsets.only(bottom: HeightDimensions.h_10),
                      decoration: const BoxDecoration(color: AppColors.white),
                      child: Row(
                        children: [
                          Expanded(
                              child: OzTextButton(
                                  height: HeightDimensions.h_45,
                                  padding: EdgeInsets.zero,
                                  title: "Apply",
                                  margin: EdgeInsets.zero,
                                  buttonColor: AppColors.appColor,
                                  fontSize: FontSize.sp_14,
                                  onTap: controller.isDisable ? null : () {
                                    if (currentJob?.jobId != null) {
                                      controller.applyJob(
                                          context, '${currentJob!.jobId}',0);
                                    }
                                  })),
                          HorizontalSpacing(width: WidthDimensions.w_10),
                          Expanded(
                              child: OzTextButton(
                                  height: HeightDimensions.h_45,
                                  borderColor:
                                      AppColors.appColor.withOpacity(0.3),
                                  textColor: AppColors.appColor,
                                  title: "Skip",
                                  margin: EdgeInsets.zero,
                                  buttonColor:
                                      AppColors.appColor.withOpacity(0.1),
                                  fontSize: FontSize.sp_14,
                                  onTap: controller.isDisable ? null : () {
                                    if (currentJob?.jobId != null) {
                                      controller.applyJob(
                                          context, '${currentJob!.jobId}',2);
                                    }
                                    Get.back();
                                  })),
                        ],
                      ),
                    ),
                  )
                : null,
          );
        });
  }

  Row buildRow(String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OzContainer(
          margin: EdgeInsets.only(top: HeightDimensions.h_6),
          height: HeightDimensions.h_5,
          width: HeightDimensions.h_5,
          decoration: const BoxDecoration(
              shape: BoxShape.circle, color: AppColors.borderColor),
        ),
        HorizontalSpacing(width: WidthDimensions.w_10),
        Flexible(
          child: OZTextWidget(
            textOverflow: TextOverflow.visible,
            title: title,
            style: AppTextStyle.normalLightTextStyle(
                FontSize.sp_12, AppColors.blackLight),
          ),
        ),
      ],
    );
  }
}
