import 'dart:convert';
String sessionLoginRequestToJson(SessionLoginRequest data) => json.encode(data.toJson());

class SessionLoginRequest {
  String deviceToken;
  String deviceType;

  SessionLoginRequest({
    required this.deviceToken,
    required this.deviceType,
  });


  Map<String, dynamic> toJson() => {
    "device_token": deviceToken,
    "device_type": deviceType,
  };
}