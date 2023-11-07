import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/presentation/ticket/ticket_controller.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_textFormField.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/spacing.dart';

class CreateTicket extends StatelessWidget {
  const CreateTicket({super.key});

  @override
  Widget build(BuildContext context) {
    final TicketController ticketController = Get.put(TicketController());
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
                                controller.openImagePicker();
                              },
                              child: SizedBox(
                                height: HeightDimensions.h_60,
                                width: HeightDimensions.h_110,
                                child: Image.asset(Images.attachFiles),
                              ),
                            ),
                          ),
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
