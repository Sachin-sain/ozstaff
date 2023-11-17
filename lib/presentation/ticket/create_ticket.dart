import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/ticket/ticket_controller.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_textFormField.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class CreateTicket extends StatefulWidget {
  const CreateTicket({super.key});

  @override
  State<CreateTicket> createState() => _CreateTicketState();
}

class _CreateTicketState extends State<CreateTicket> {
  final TicketController ticketController = Get.put(TicketController());

  @override
  void initState() {
    ticketController.clear();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: ticketController,
      id: ControllerBuilders.createTicketController,
      builder: (controller) {
        return GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: OZScaffold(
              bottomNavigationBar: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: WidthDimensions.w_15,
                      vertical: HeightDimensions.h_15),
                  child: OzTextButton(
                      title: "Submit",
                      margin: EdgeInsets.zero,
                      buttonColor: AppColors.appColor,
                      fontSize: FontSize.sp_16,
                      onTap: () {
                        controller.createNewTickets(
                          context,
                        );
                      }),
                ),
              ),
              bottom: false,
              safeArea: AppColors.white,
              appBar: PreferredSize(
                  preferredSize: Size.fromHeight(HeightDimensions.h_50),
                  child: Stack(
                    children: [
                      const OzAppBar(
                          title: 'Create Payroll Query', backButton: true),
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
              body: Stack(
                children: [
                  SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: WidthDimensions.w_15,
                          right: WidthDimensions.w_15),
                      child: Column(
                        children: [
                          VerticalSpacing(height: HeightDimensions.h_30),
                          // OzTextField(
                          //   readOnly: true,
                          //   label: 'Contact',
                          //   color: AppColors.borderColorLight,
                          //   borderRadius: HeightDimensions.h_12,
                          //   boldStyle: true,
                          //   controller: TextEditingController(
                          //       text: LocalStorage.getString(
                          //           GetXStorageConstants.userName)),
                          //   style: AppTextStyle.themeNormalLightTextStyle(
                          //       fontSize: FontSize.sp_12,
                          //       color: AppColors.blackLight),
                          //   hintText: 'Type here...',
                          //   floatingLabelBehavior: FloatingLabelBehavior.always,
                          // ),
                          // VerticalSpacing(height: HeightDimensions.h_20),
                          OzTextField(
                            controller: controller.companyController,
                            label: 'Company',
                            color: AppColors.borderColorLight,
                            borderRadius: HeightDimensions.h_12,
                            boldStyle: true,
                            style: AppTextStyle.themeNormalLightTextStyle(
                                fontSize: FontSize.sp_12,
                                color: AppColors.blackLight),
                            hintText: 'Type here...',
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                          ),
                          VerticalSpacing(height: HeightDimensions.h_20),
                          OzTextField(
                            controller: controller.subjectController,
                            label: 'Subject',
                            color: AppColors.borderColorLight,
                            borderRadius: HeightDimensions.h_12,
                            boldStyle: true,
                            style: AppTextStyle.themeNormalLightTextStyle(
                                fontSize: FontSize.sp_12,
                                color: AppColors.blackLight),
                            hintText: 'Type here...',
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                          ),
                          VerticalSpacing(height: HeightDimensions.h_20),
                          OzTextField(
                            controller: controller.descriptionController,
                            label: 'Description',
                            color: AppColors.borderColorLight,
                            borderRadius: HeightDimensions.h_12,
                            maxlines: 6,
                            boldStyle: true,
                            heightEnable: false,
                            style: AppTextStyle.themeNormalLightTextStyle(
                                fontSize: FontSize.sp_12,
                                color: AppColors.black),
                            hintText: 'Type here...',
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: () {
                                showCupertinoSheet(context, controller);
                              },
                              child: SizedBox(
                                height: HeightDimensions.h_60,
                                width: HeightDimensions.h_110,
                                child: Image.asset(Images.attachFiles),
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              VerticalSpacing(height: HeightDimensions.h_10),
                              ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: controller.attachFiles.length,
                                  itemBuilder: (c, i) {
                                    return OzContainer(
                                      margin: EdgeInsets.only(
                                          bottom: HeightDimensions.h_10),
                                      decoration: BoxDecoration(
                                          color: AppColors.borderColorLight,
                                          borderRadius: BorderRadius.circular(
                                              HeightDimensions.h_10)),
                                      padding: EdgeInsets.only(
                                          top: HeightDimensions.h_8,
                                          bottom: HeightDimensions.h_8,
                                          left: WidthDimensions.w_10,
                                          right: WidthDimensions.w_10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                              height: HeightDimensions.h_30,
                                              width: WidthDimensions.w_30,
                                              child:
                                                  Image.asset(Images.folder)),
                                          SizedBox(
                                            width: WidthDimensions.w_10,
                                          ),
                                          Flexible(
                                            fit: FlexFit.tight,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: WidthDimensions.w_250,
                                                  child: OZTextWidget(
                                                      softWrap: false,
                                                      textOverflow:
                                                          TextOverflow.ellipsis,
                                                      title: controller
                                                          .attachFiles[i].name,
                                                      style: AppTextStyle
                                                          .normalTextStyle(
                                                              FontSize.sp_10,
                                                              AppColors.black)),
                                                ),
                                                OZTextWidget(
                                                    title: controller
                                                        .getFileSizeString(
                                                            bytes: controller
                                                                    .attachFiles[
                                                                        i]
                                                                    .size ??
                                                                0),
                                                    style: AppTextStyle
                                                        .normalTextStyle(
                                                            FontSize.sp_10,
                                                            AppColors.black)),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            width: WidthDimensions.w_10,
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              controller.onRemove(i);
                                            },
                                            child: OzContainer(
                                              height: HeightDimensions.h_20,
                                              width: HeightDimensions.h_20,
                                              padding: EdgeInsets.all(
                                                  HeightDimensions.h_2),
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color:
                                                      AppColors.appColorLight),
                                              child: const Center(
                                                  child: Icon(Icons.close,
                                                      color: AppColors.white,
                                                      size: 12)),
                                            ),
                                          )
                                        ],
                                      ),
                                    );
                                  })
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  if (controller.isLoading)
                    const Center(
                      child: OZActivityIndicator(),
                    )
                ],
              )),
        );
      },
    );
  }
}

void showCupertinoSheet(BuildContext context, TicketController controller) {
  showCupertinoModalPopup(
    context: context,
    builder: (BuildContext context) {
      return CupertinoActionSheet(
        actions: [
          GestureDetector(
              onTap: () {
                Get.back();
                controller.openImagePicker(context, ImageSource.camera);
              },
              child: Padding(
                padding: EdgeInsets.only(
                    top: HeightDimensions.h_15,
                    bottom: HeightDimensions.h_15,
                    left: WidthDimensions.w_15),
                child: OZTextWidget(
                    title: 'Camera',
                    style: AppTextStyle.normalTextStyle(
                        FontSize.sp_14, AppColors.black)),
              )),
          GestureDetector(
              onTap: () {
                Get.back();
                controller.openImagePicker(context, ImageSource.gallery);
              },
              child: Padding(
                padding: EdgeInsets.only(
                    top: HeightDimensions.h_15,
                    bottom: HeightDimensions.h_15,
                    left: WidthDimensions.w_15),
                child: OZTextWidget(
                    title: 'Gallery',
                    style: AppTextStyle.normalTextStyle(
                        FontSize.sp_14, AppColors.black)),
              )),
          GestureDetector(
              onTap: () {
                Get.back();
                controller.getVideo(context);
              },
              child: Padding(
                padding: EdgeInsets.only(
                    top: HeightDimensions.h_15,
                    bottom: HeightDimensions.h_15,
                    left: WidthDimensions.w_15),
                child: OZTextWidget(
                    title: 'Video',
                    style: AppTextStyle.normalTextStyle(
                        FontSize.sp_14, AppColors.black)),
              )),
          // GestureDetector(
          //     onTap: () {
          //       controller.pickFile(context);
          //     },
          //     child: Padding(
          //       padding: EdgeInsets.only(
          //           top: HeightDimensions.h_15,
          //           bottom: HeightDimensions.h_15,
          //           left: WidthDimensions.w_15),
          //       child: OZTextWidget(
          //           title: 'Document',
          //           style: AppTextStyle.normalTextStyle(
          //               FontSize.sp_14, AppColors.black)),
          //     )),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            Get.back();
          },
          child: OZTextWidget(
              title: 'Cancel',
              style: AppTextStyle.normalTextStyle(
                  FontSize.sp_14, AppColors.black)),
        ),
      );
    },
  );
}
