import 'dart:convert';
String loginRequestToJson(LoginRequest data) => json.encode(data.toJson());

class LoginRequest {
  String email;
  String password;
  String deviceToken;
  String deviceType;

  LoginRequest({
    required this.email,
    required this.password,
    required this.deviceToken,
    required this.deviceType
  });


  Map<String, dynamic> toJson() => {
    "email": email,
    "password": password,
    "device_token" : deviceToken,
    "device_type" : deviceType
  };
}