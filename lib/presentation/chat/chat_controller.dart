import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ozstaff/constants/constants.dart';
import 'package:ozstaff/core/errors/exceptions.dart';
import 'package:ozstaff/core/errors/failures.dart';
import 'package:ozstaff/datasource/local/local_storage.dart';
import 'package:ozstaff/datasource/remote/models/request/chat_reply_request.dart';
import 'package:ozstaff/datasource/repository_Impl/chat_repository_impl.dart';
import 'package:ozstaff/utils/extensions.dart';
import 'package:ozstaff/widgets/snackbar.dart';

class ChatController extends GetxController {
  ChatRepositoryImpl repositoryImpl = ChatRepositoryImpl();
  final firebaseID = LocalStorage.getString(GetXStorageConstants.firebaseID);
  final recieverKey = 'bwCkLVQBTRSSUHapIzDBcZR5EJJ2';
  final database = FirebaseDatabase.instance;
  String chatPushid = '';
  late DatabaseReference messagesRef;
  late StreamSubscription<DatabaseEvent> messagesSubscription;
  bool isLoading = false;
  final ScrollController scrollController = ScrollController();
  final chatTextController = TextEditingController();

  List<ChatReplyRequest> chatMessages = [];
  void scrollToLatestTicket() {
    if (scrollController.hasClients) {
      final position = scrollController.position.minScrollExtent;
      scrollController.jumpTo(position);
    }
  }

  getChats() async {
    if (LocalStorage.getString(GetXStorageConstants.firebaseID).isNotEmpty) {
      final messagesRef = database
          .ref(FirebaseCollection.kMessage)
          .child(LocalStorage.getString(GetXStorageConstants.firebaseID));

      messagesSubscription = messagesRef.onValue.listen(
        (DatabaseEvent event) {
          if (event.snapshot.exists) {
            final ff = (event.snapshot.value as Map)['chat_push_id'];
            print(ff);
          }
          Map<String, dynamic>.from(event.snapshot.value as dynamic)
              .forEach((key, value) {
            print(key);
            print(value);
            print(key);
          });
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

  loadAllMessages() {
    isLoading = true;
    update([ControllerBuilders.chatController]);
    database
        .ref(FirebaseCollection.kMessage)
        .child(chatPushid)
        .onValue
        .listen((event) {
      print('loadAllMessages added: ${event.snapshot.value}');
      if (event.snapshot.children.isNotEmpty) {
        isLoading = false;
        update([ControllerBuilders.chatController]);
        chatMessages.clear();
        List<ChatReplyRequest> messages = [];
        for (var child in event.snapshot.children) {
          var map = Map<String, dynamic>.from(child.value as dynamic);
          String mesage = map['message'] ?? '';
          String createAt = map['created_at'] ?? '';
          String receiver = map['reciver_key'] ?? '';
          String senderKey = map['sender_key'] ?? '';
          String type = map['message_type'] ?? '';
          final chat = ChatReplyRequest(
            createdAt: createAt,
            senderKey: senderKey,
            reciverSeenstatus: false,
            message: mesage,
            reciverKey: receiver,
            messageType: type,
          );

          messages.add(chat);
          print(mesage);
        }
        chatMessages = messages.reversed.toList();
        update([ControllerBuilders.chatController]);
      }
    });
  }

  createChatIfNotExist() {
    chatPushid = database
            .ref(FirebaseCollection.kMessage)
            .child(firebaseID)
            .push()
            .key ??
        '';
    final now = DateTime.now();
    final createdAt = now.toDateString(DateFormats.yyyyMMddHHmmss);
    database
        .ref(FirebaseCollection.kFriends)
        .child(firebaseID)
        .child(recieverKey)
        .set({
      'chat_push_id': chatPushid,
      'typing_status': false,
      'created_at': createdAt
    });
    database
        .ref(FirebaseCollection.kFriends)
        .child(recieverKey)
        .child(firebaseID)
        .set({
      'chat_push_id': chatPushid,
      'typing_status': false,
      'created_at': createdAt
    });
  }

  bool isTopLeftRounded(int index) {
    final chat = chatMessages[index];
    if (chat.isSenderMe()) {
      return true;
    }

    return isPreviousSenderSame(index);
  }

  bool isTopRightRounded(int index) {
    final chat = chatMessages[index];
    if (!chat.isSenderMe()) {
      return true;
    }

    return isPreviousSenderSame(index);
  }

  bool isSentMessgeRounded(int index) {
    return index >= 0;
  }

  bool isPreviousSenderSame(int index) {
    int previousIndex = index - 1;
    if (previousIndex <= 0) {
      return false;
    }
    final previousChat = chatMessages[previousIndex];
    final message = chatMessages[index];
    return previousChat.senderKey == message.senderKey;
  }

  getFriends() async {
    if (LocalStorage.getString(GetXStorageConstants.firebaseID).isNotEmpty) {
      messagesRef = database.ref(FirebaseCollection.kFriends).child(
          LocalStorage.getString(GetXStorageConstants.firebaseID)); //friends
      final messagesQuery = messagesRef.limitToLast(10);
      isLoading = true;
      update([ControllerBuilders.chatController]);

      messagesSubscription = messagesQuery.onValue.listen(
        (DatabaseEvent event) {
          isLoading = false;
          update([ControllerBuilders.chatController]);

          if (event.snapshot.children.isNotEmpty) {
            for (var child in event.snapshot.children) {
              var map = Map<String, dynamic>.from(child.value as dynamic);
              //  if (child.key == recieverKey) {
              chatPushid = map['chat_push_id'];
              // }
              print(chatPushid);
            }
            if (chatPushid.isEmpty) {
              // createChatIfNotExist();
            } else {
              loadAllMessages();
            }
          }
          print('Child added: ${event.snapshot.value}');
        },
        onError: (Object o) {
          final error = o as FirebaseException;
          print('Error: ${error.code} ${error.message}');
        },
      );
    }
  }

  sendMessageFirebase(BuildContext context) async {
    if (chatTextController.text.isNotEmpty) {
      const messageType = 'text';

      final now = DateTime.now();
      final createdAt = now.toDateString(DateFormats.yyyyMMddHHmmss);
      final msgPushId = chatPushid;
      final parameters = {
        'created_at': createdAt,
        'sender_key': firebaseID,
        'reciver_seen_status': false,
        'message': chatTextController.text,
        'reciver_key': recieverKey,
        'message_type': messageType
      };
      final autoId = database
              .ref(FirebaseCollection.kMessage)
              .child(firebaseID)
              .push()
              .key ??
          '';
      if (autoId.isNotEmpty) {
        database
            .ref(FirebaseCollection.kMessage)
            .child(msgPushId)
            .child(autoId)
            .set(parameters);
      }

      // database
      //     .ref(FirebaseCollection.kFriends)
      //     .child(firebaseID)
      //     .child(reciverKey)
      //     .set({
      //   'chat_push_id': msgPushId,
      //   'typing_status': false,
      //   'created_at': '2023-11-19 01:00:00'
      // });
      // database
      //     .ref(FirebaseCollection.kFriends)
      //     .child(reciverKey)
      //     .child(firebaseID)
      //     .set({
      //   'chat_push_id': msgPushId,
      //   'typing_status': false,
      //   'created_at': '2023-11-19 01:00:00'
      // });
      final chatModel = ChatReplyRequest(
          createdAt: createdAt,
          senderKey: firebaseID,
          reciverSeenstatus: false,
          message: chatTextController.text,
          reciverKey: recieverKey,
          messageType: messageType);
      chatMessages.insert(0, chatModel);

      chatTextController.text = '';
      scrollToLatestTicket();
      update([ControllerBuilders.chatController]);

      final data = await repositoryImpl.replyMessageChat(chatModel);
      data.fold((l) {
        if (l is ServerFailure) {
          CommonAlert.showAlert(
              context: context,
              message: l.message,
              forceAlert: l.type == ExceptionType.logout,
              onTap: () {
                if (l.type == ExceptionType.logout) {
                  logoutUser();
                }
              });
          update([ControllerBuilders.chatController]);
        }
      }, (r) {
        update([ControllerBuilders.chatController]);
      });
    }
    /*
      
             let parameter = [
                    "created_at" : currentdate,
                    "sender_key" : CurrentFirebaseId ,
                    "reciver_seen_status" : false,
                    "message" : text,
                    "reciver_key" : receiverId,
                    "message_type" : Type
                ] as [String : Any]
       */
  }
}

class ChatMessage {
  String messageContent;
  MessageType messageType;
  ChatMessage({required this.messageContent, required this.messageType});
}

enum MessageType { sender, receiver }
