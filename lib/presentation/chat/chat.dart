import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/presentation/chat/chat_controller.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
import 'package:ozstaff/widgets/oz_chat_text_field.dart';
import 'package:ozstaff/widgets/oz_container.dart';
import 'package:ozstaff/widgets/oz_scaffold.dart';
import 'package:ozstaff/widgets/oz_textFormField.dart';
import 'package:ozstaff/widgets/oz_text_widget.dart';
import 'package:ozstaff/widgets/spacing.dart';

class Chat extends StatefulWidget {
  const Chat({Key? key}) : super(key: key);

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final ChatController chatController = Get.put(ChatController());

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
                        controller.sendMessage();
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
            body: Padding(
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
                      itemCount: controller.messages.length,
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
                            alignment:
                                (controller.messages[index].messageType ==
                                        MessageType.receiver
                                    ? Alignment.topLeft
                                    : Alignment.topRight),
                            child: OzContainer(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color:
                                    (controller.messages[index].messageType ==
                                            MessageType.receiver
                                        ? AppColors.borderColor.withOpacity(0.6)
                                        : AppColors.appColor),
                              ),
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                maxLines: null,
                                controller.messages[index].messageContent,
                                style: AppTextStyle.normalTextStyle(
                                    FontSize.sp_11,
                                    controller.messages[index].messageType ==
                                            MessageType.receiver
                                        ? AppColors.black
                                        : AppColors.white),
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
          );
        });
  }
}
