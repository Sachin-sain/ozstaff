import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/approutes.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/presentation/ticket/ticket_controller.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/no_record_container.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_textFormField.dart';
import 'package:ozstaff/widgets/oz_text_button.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  final TicketController ticketController = Get.put(TicketController());

  @override
  void initState() {
    ticketController.initScrollController();
    ticketController.getAllTickets(context);

    super.initState();
  }

  @override
  void dispose() {
    ticketController.listScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: ticketController,
        id: ControllerBuilders.ticketController,
        builder: (controller) {
          return OZScaffold(
            appBar: PreferredSize(
                preferredSize: Size.fromHeight(HeightDimensions.h_60),
                child: const OzAppBar(title: 'All Tickets')),
            body: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: WidthDimensions.w_15, right: WidthDimensions.w_15),
                  child: Column(
                    children: [
                      VerticalSpacing(height: HeightDimensions.h_20),
                      OzTextLabelField(
                        controller: controller.keywordController,
                        prefixIcon: Image.asset(Images.search, scale: 3),
                        hintText: 'Search',
                        color: AppColors.borderColorLight,
                        inputAction: TextInputAction.search,
                        onFieldSubmitted: (value) {
                          controller.getAllTickets(context);
                        },
                      ),
                      (controller.allTickets.isEmpty && !controller.isLoading)
                          ? SizedBox(
                              height: HeightDimensions.halfDeviceHeight,
                              child: NoRecordContainer(
                                message: controller
                                        .keywordController.text.isEmpty
                                    ? Constants.noTicketsAvailableErrorMessage
                                    : Constants.noTicketsFoundErrorMessage,
                                iconName:
                                    controller.keywordController.text.isEmpty
                                        ? Images.noTickets
                                        : Images.cantLogin,
                              ),
                            )
                          : Expanded(
                              child: ListView.builder(
                                  controller: controller.listScrollController,
                                  itemCount: controller.allTickets.length,
                                  itemBuilder: (c, i) {
                                    final ticket = controller.allTickets[i];
                                    final createtedate = ticket.updatedAt;
                                    final dateFormated =
                                        createtedate?.toDateString(
                                                DateFormats.eeeDdMMMyyyy) ??
                                            '';
                                    return OzContainer(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: WidthDimensions.w_10,
                                          vertical: HeightDimensions.h_10),
                                      margin: EdgeInsets.only(
                                          top: HeightDimensions.h_15),
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                          color: AppColors.borderColorLight,
                                          border: Border.all(
                                              color: AppColors.borderColor),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: OZTextWidget(
                                                    title: ticket.subject
                                                            ?.capitalizeFirstChar() ??
                                                        '',
                                                    maxLines: 2,
                                                    style: AppTextStyle
                                                        .themeBoldNormalTextStyle(
                                                            fontSize: FontSize
                                                                .sp_18)),
                                              ),
                                              OzContainer(
                                                padding: EdgeInsets.only(
                                                    top: HeightDimensions.h_3,
                                                    bottom:
                                                        HeightDimensions.h_3,
                                                    left: WidthDimensions.w_10,
                                                    right:
                                                        WidthDimensions.w_10),
                                                decoration: BoxDecoration(
                                                    color: AppColors.appColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            6)),
                                                child: Center(
                                                  child: OZTextWidget(
                                                      title: dateFormated,
                                                      style: AppTextStyle
                                                          .normalTextStyle(
                                                              FontSize.sp_9,
                                                              AppColors.white)),
                                                ),
                                              )
                                            ],
                                          ),
                                          VerticalSpacing(
                                              height: HeightDimensions.h_10),
                                          OZTextWidget(
                                              title: ticket.descriptionText
                                                      ?.capitalizeFirstChar() ??
                                                  '',
                                              maxLines: 2,
                                              style:
                                                  AppTextStyle.normalTextStyle(
                                                      FontSize.sp_10,
                                                      AppColors.black)),
                                          VerticalSpacing(
                                              height: HeightDimensions.h_10),
                                          OZTextWidget(
                                              title: 'Status: ${ticket.status}',
                                              style: AppTextStyle
                                                  .themeBoldNormalTextStyle(
                                                      fontSize:
                                                          FontSize.sp_12)),
                                          OZTextWidget(
                                              title: LocalStorage.getString(
                                                  GetXStorageConstants.email),
                                              style:
                                                  AppTextStyle.normalTextStyle(
                                                      FontSize.sp_12,
                                                      AppColors.black)),
                                        ],
                                      ),
                                    );
                                  })),
                      VerticalSpacing(height: HeightDimensions.h_10),
                    ],
                  ),
                ),
                if (controller.isLoading)
                  const Center(
                    child: OZActivityIndicator(),
                  )
              ],
            ),
            bottomNavigationBar: Container(
              color: AppColors.white,
              padding: EdgeInsets.only(
                top: HeightDimensions.h_10,
                left: WidthDimensions.w_15,
                right: WidthDimensions.w_15,
                bottom: HeightDimensions.h_10,
              ),
              child: OzTextButton(
                title: "Raise Payroll Query",
                margin: EdgeInsets.zero,
                buttonColor: AppColors.appColor,
                fontSize: FontSize.sp_16,
                onTap: () => Get.toNamed(AppRoutes.createTicket),
              ),
            ),
          );
        });
  }
}
