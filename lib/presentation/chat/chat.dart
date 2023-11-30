import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/chat/chat_controller.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/no_record_container.dart';
import 'package:ozstaff/widgets/oz_activity_indicator.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_chat_text_field.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/spacing.dart';

class Chat extends StatefulWidget {
  const Chat({Key? key}) : super(key: key);

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final ChatController chatController = Get.put(ChatController());

  @override
  void initState() {
    chatController.loadAllMessages();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        id: ControllerBuilders.chatController,
        init: chatController,
        builder: (controller) {
          return OZScaffold(
            bottomNavigationBar: Padding(
              padding: EdgeInsets.only(
                  left: WidthDimensions.w_20, right: WidthDimensions.w_20),
              child: OzContainer(
                padding: EdgeInsets.only(top: HeightDimensions.h_3),
                decoration: const BoxDecoration(color: AppColors.scaffold),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                        child: OZChatTextField(
                      hintText: 'Reply.....',
                      controller: controller.chatTextController,
                    )),
                    HorizontalSpacing(width: WidthDimensions.w_15),
                    GestureDetector(
                      onTap: () {
                        controller.sendMessageFirebase(context);
                      },
                      child: OzContainer(
                        margin: EdgeInsets.only(bottom: HeightDimensions.h_20),
                        padding: EdgeInsets.all(HeightDimensions.h_10),
                        height: HeightDimensions.h_40,
                        width: HeightDimensions.h_40,
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle, color: AppColors.appColor),
                        child: Image.asset(Images.chatIcon),
                      ),
                    )
                  ],
                ),
              ),
            ),
            appBar: PreferredSize(
                preferredSize: Size.fromHeight(HeightDimensions.h_50),
                child: const OzAppBar(title: 'Chat')),
            body: GestureDetector(
              onTap: () {
                FocusScope.of(context).requestFocus(FocusNode());
              },
              child: Stack(
                children: [
                  (controller.chatMessages.isEmpty && !controller.isLoading)
                      ? Padding(
                          padding:
                              EdgeInsets.only(bottom: HeightDimensions.h_80),
                          child: const Center(
                            child: NoRecordContainer(
                                message: Constants.noChatMessage,
                                iconName: Images.noNotification),
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            FocusScope.of(context).requestFocus(FocusNode());
                          },
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: WidthDimensions.w_20,
                              right: WidthDimensions.w_20,
                              bottom: HeightDimensions.h_60,
                            ),
                            child: Column(
                              children: <Widget>[
                                Expanded(
                                  child: ListView.builder(
                                    reverse: true,
                                    controller: controller.scrollController,
                                    itemCount: controller.chatMessages.length,
                                    shrinkWrap: true,
                                    padding: EdgeInsets.only(
                                        top: HeightDimensions.h_10,
                                        bottom: HeightDimensions.h_10),
                                    itemBuilder: (context, index) {
                                      return OzContainer(
                                        padding: EdgeInsets.only(
                                            top: HeightDimensions.h_10,
                                            bottom: HeightDimensions.h_10),
                                        child: Align(
                                          alignment: (controller
                                                  .chatMessages[index]
                                                  .isSenderMe()
                                              ? Alignment.topRight
                                              : Alignment.topLeft),
                                          child: OzContainer(
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                topLeft: controller
                                                        .isSentMessgeRounded(
                                                            index)
                                                    ? const Radius.circular(15)
                                                    : Radius.zero,
                                                topRight: controller
                                                        .isSentMessgeRounded(
                                                            index)
                                                    ? const Radius.circular(15)
                                                    : Radius.zero,
                                                bottomLeft:
                                                    const Radius.circular(15),
                                                bottomRight:
                                                    const Radius.circular(15),
                                              ),
                                              color: (controller
                                                      .chatMessages[index]
                                                      .isSenderMe()
                                                  ? AppColors.appColor
                                                  : AppColors.borderColor
                                                      .withOpacity(0.6)),
                                            ),
                                            padding: const EdgeInsets.all(12),
                                            child: Text(
                                              maxLines: null,
                                              controller
                                                  .chatMessages[index].message,
                                              style:
                                                  AppTextStyle.normalTextStyle(
                                                      FontSize.sp_11,
                                                      controller.chatMessages[
                                                                  index]
                                                              .isSenderMe()
                                                          ? AppColors.white
                                                          : AppColors.black),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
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
              ),
            ),
          );
        });
  }
}
