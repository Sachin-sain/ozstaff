import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';

class ChatController extends GetxController {
  final database = FirebaseDatabase.instance;

  late DatabaseReference messagesRef;
  late StreamSubscription<DatabaseEvent> messagesSubscription;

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

  getChats() async {
    if (LocalStorage.getString(GetXStorageConstants.firebaseID).isNotEmpty) {
      messagesRef = database.ref(FirebaseCollection.kChat);
      final messagesQuery = messagesRef.limitToLast(10);

      messagesSubscription = messagesQuery.onValue.listen(
        (DatabaseEvent event) {
          print('Child added: ${event.snapshot.value}');
        },
        onError: (Object o) {
          final error = o as FirebaseException;
          print('Error: ${error.code} ${error.message}');
        },
      );
      // print("=================> chats $documents");
    }
  }

  getFriends() async {
    if (LocalStorage.getString(GetXStorageConstants.firebaseID).isNotEmpty) {
      messagesRef = database.ref(FirebaseCollection.kFriends).child(
          LocalStorage.getString(GetXStorageConstants.firebaseID)); //friends
      final messagesQuery = messagesRef.limitToLast(10);

      messagesSubscription = messagesQuery.onValue.listen(
        (DatabaseEvent event) {
          print('Child added: ${event.snapshot.value}');
        },
        onError: (Object o) {
          final error = o as FirebaseException;
          print('Error: ${error.code} ${error.message}');
        },
      );
      // print("=================> chats $documents");
    }
    // getChats();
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

  sendMessageFirebase() {
    final firebaseID = LocalStorage.getString(GetXStorageConstants.firebaseID);
    final msgPushId =
        database.ref(FirebaseCollection.kMessage).child(firebaseID).key;
        
  }
}

class ChatMessage {
  String messageContent;
  MessageType messageType;
  ChatMessage({required this.messageContent, required this.messageType});
}

enum MessageType { sender, receiver }
