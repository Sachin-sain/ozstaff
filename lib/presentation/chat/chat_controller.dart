import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';

class ChatController extends GetxController {
  Reference reference = FirebaseStorage.instance.ref();

  final ScrollController scrollController = ScrollController();
  final chatTextController = TextEditingController();
  List<ChatMessage> messages = [
    ChatMessage(
        messageContent: "Hello, Will", messageType: MessageType.receiver),
    ChatMessage(
        messageContent: "How have you been?", messageType: MessageType.sender),
    ChatMessage(
        messageContent: "Hey Kriss, I am doing fine dude. wbu?",
        messageType: MessageType.receiver),
    ChatMessage(
        messageContent: "ehhhh, doing OK.", messageType: MessageType.sender),
    ChatMessage(
        messageContent: "Is there any thing wrong?",
        messageType: MessageType.receiver),
  ];

  void scrollToLatestTicket() {
    if (scrollController.hasClients) {
      final position = scrollController.position.minScrollExtent;
      scrollController.jumpTo(position);
    }
  }

  loadAllChats(){
     Reference userRef = reference.child('users');
  }

  sendMessage() {
    if (chatTextController.text.isNotEmpty) {
      final mesage = ChatMessage(
          messageContent: chatTextController.text,
          messageType: MessageType.sender);
      messages.insert(0, mesage);
      update([ControllerBuilders.chatController]);

      chatTextController.text = '';
      scrollToLatestTicket();
    }
    update([ControllerBuilders.chatController]);
  }
}

class ChatMessage {
  String messageContent;
  MessageType messageType;
  ChatMessage({required this.messageContent, required this.messageType});
}

enum MessageType { sender, receiver }
