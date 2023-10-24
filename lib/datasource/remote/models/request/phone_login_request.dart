import 'dart:convert';
String phoneLoginRequestToJson(PhoneLoginRequest data) => json.encode(data.toJson());

class PhoneLoginRequest {
  String mobile;

  PhoneLoginRequest({
    required this.mobile,

  });


  Map<String, dynamic> toJson() => {
    "phone": mobile,
  };
}