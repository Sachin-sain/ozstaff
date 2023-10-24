import 'dart:convert';
String createPasswordRequestToJson(CreatePasswordRequest data) => json.encode(data.toJson());

class CreatePasswordRequest {
  String password;
  String passwordConfirmation;

  CreatePasswordRequest({
    required this.password,
    required this.passwordConfirmation,
  });


  Map<String, dynamic> toJson() => {
    "password": password,
    "password_confirmation": passwordConfirmation,
  };
}