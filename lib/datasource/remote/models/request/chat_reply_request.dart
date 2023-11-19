import 'dart:convert';

String chatReplyRequestRequestToJson(ChatReplyRequest data) =>
    json.encode(data.toJson());

class ChatReplyRequest {
  final String createdAt;
  final String senderKey;
  final bool reciverSeenstatus;
  final String message;
  final String reciverKey;
  final String messageType;

  ChatReplyRequest({
    required this.createdAt,
    required this.senderKey,
    required this.reciverSeenstatus,
    required this.message,
    required this.reciverKey,
    required this.messageType,
  });

  Map<String, dynamic> toJson() => {
        'created_at': createdAt,
        'sender_key': senderKey, //checkout/checkin
        'reciver_seen_status': reciverSeenstatus,
        'message': message,
        'reciver_key': reciverKey,
        'message_type': messageType,
      };
}
