import 'dart:convert';

NotificationResponse notificationResponseFromJson(String str) => NotificationResponse.fromJson(json.decode(str));


class NotificationResponse {
  final String? message;
  final List<NotificationData>? data;

  NotificationResponse({
    this.message,
    this.data,
  });

  factory NotificationResponse.fromJson(Map<String, dynamic> json) => NotificationResponse(
    message: json["message"],
    data: json["data"] == null ? [] : List<NotificationData>.from(json["data"]!.map((x) => NotificationData.fromJson(x))),
  );

}

class NotificationData {
  final int? id;
  final int? jobseekerId;
  final int? bulkNotificationJobseekerId;
  final String? title;
  final String? description;
  final String? photo;
  final String? video;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? photoUrl;
  final int? imageHeight;
  final int? imageWidth;

  NotificationData({
    this.id,
    this.jobseekerId,
    this.bulkNotificationJobseekerId,
    this.title,
    this.description,
    this.photo,
    this.video,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.photoUrl,
    this.imageHeight,
    this.imageWidth,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) => NotificationData(
    id: json["id"],
    jobseekerId: json["jobseeker_id"],
    bulkNotificationJobseekerId: json["bulk_notification_jobseeker_id"],
    title: json["title"],
    description: json["description"],
    photo: json["photo"],
    video: json["video"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    photoUrl: json["photo_url"],
    imageHeight: json["image_height"],
    imageWidth: json["image_width"],
  );

}
