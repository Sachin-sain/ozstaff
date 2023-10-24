import 'dart:convert';
String otpRequestToJson(OtpRequest data) => json.encode(data.toJson());

class OtpRequest {
  String type;
  String login;
  String otp;

  OtpRequest({
    required this.type,
    required this.login,
    required this.otp,
  });


  Map<String, dynamic> toJson() => {
    "type": type,
    "login": login,
    "otp" : otp,
  };
}