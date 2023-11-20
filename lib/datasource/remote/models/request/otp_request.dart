import 'dart:convert';

String otpRequestToJson(OtpRequest data) => json.encode(data.toJson());

class OtpRequest {
  String type;
  String login;
  String otp;
  String deviceToken;

  OtpRequest(
      {required this.type,
      required this.login,
      required this.otp,
      required this.deviceToken});

  Map<String, dynamic> toJson() => {
        "type": type,
        "login": login,
        "otp": otp,
        "device_token": deviceToken,
      };
}
