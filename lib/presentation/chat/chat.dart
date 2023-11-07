import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ozstaff/constants/appcolors.dart';
import 'package:ozstaff/constants/apptextstyle.dart';
import 'package:ozstaff/constants/dimensions.dart';
import 'package:ozstaff/constants/fontsize.dart';
import 'package:ozstaff/constants/images.dart';
import 'package:ozstaff/widgets/oz_appbar.dart';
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
  List<ChatMessage> messages = [
    ChatMessage(messageContent: "Hello, Will", messageType: "receiver"),
    ChatMessage(messageContent: "How have you been?", messageType: "receiver"),
    ChatMessage(
        messageContent: "Hey Kriss, I am doing fine dude. wbu?",
        messageType: "sender"),
    ChatMessage(messageContent: "ehhhh, doing OK.", messageType: "receiver"),
    ChatMessage(
        messageContent: "Is there any thing wrong?", messageType: "sender"),
  ];
  final textEditor = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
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
                  child: OzTextLabelField(
                maxlines: 6,
                inputFormatters: [LengthLimitingTextInputFormatter(140)],
                color: AppColors.borderColor.withOpacity(0.6),
                borderColor: AppColors.transParent,
                hintText: 'Reply.....',
                controller: textEditor,
              )),
              HorizontalSpacing(width: WidthDimensions.w_15),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (textEditor.text.isNotEmpty) {
                      messages.add(ChatMessage(
                          messageContent: textEditor.text,
                          messageType: "sender"));
                    }
                    textEditor.text = '';
                  });
                  _scrollController.animateTo(
                    0.0,
                    curve: Curves.easeOut,
                    duration: const Duration(milliseconds: 300),
                  );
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
            left: WidthDimensions.w_20, right: WidthDimensions.w_20),
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              ListView.builder(
                controller: _scrollController,
                itemCount: messages.length,
                shrinkWrap: true,
                padding: EdgeInsets.only(
                    top: HeightDimensions.h_10, bottom: HeightDimensions.h_10),
                itemBuilder: (context, index) {
                  return OzContainer(
                    padding: EdgeInsets.only(
                        top: HeightDimensions.h_10,
                        bottom: HeightDimensions.h_10),
                    child: Align(
                      alignment: (messages[index].messageType == "receiver"
                          ? Alignment.topLeft
                          : Alignment.topRight),
                      child: OzContainer(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: (messages[index].messageType == "receiver"
                              ? AppColors.borderColor.withOpacity(0.6)
                              : AppColors.appColor),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: OZTextWidget(
                          title: messages[index].messageContent,
                          style: AppTextStyle.normalTextStyle(
                              FontSize.sp_11,
                              messages[index].messageType == "receiver"
                                  ? AppColors.black
                                  : AppColors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChatMessage {
  String messageContent;
  String messageType;
  ChatMessage({required this.messageContent, required this.messageType});
}
