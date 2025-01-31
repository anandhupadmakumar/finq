// To parse this JSON data, do
//
//     final loginModal = loginModalFromJson(jsonString);

import 'dart:convert';

LoginModal loginModalFromJson(String str) =>
    LoginModal.fromJson(json.decode(str));

String loginModalToJson(LoginModal data) => json.encode(data.toJson());

class LoginModal {
  String code;
  String message;
  User user;

  LoginModal({
    required this.code,
    required this.message,
    required this.user,
  });

  factory LoginModal.fromJson(Map<String, dynamic> json) => LoginModal(
        code: json["Code"].toString(),
        message: json["Message"],
        user: User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "Code": code,
        "Message": message,
        "user": user.toJson(),
      };
}

class User {
  String id;
  String firstname;
  String lastname;
  String email;
  String qid;
  String apiToken;
  String updatedAt;

  User({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.qid,
    required this.apiToken,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"].toString(),
        firstname: json["firstname"],
        lastname: json["lastname"],
        email: json["email"],
        qid: json["qid"].toString(),
        apiToken: json["api_token"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "firstname": firstname,
        "lastname": lastname,
        "email": email,
        "qid": qid,
        "api_token": apiToken,
        "updated_at": updatedAt,
      };
}
