// To parse this JSON data, do
//
//     final loginModal = loginModalFromJson(jsonString);

import 'dart:convert';

LoginModal loginModalFromJson(String str) =>
    LoginModal.fromJson(json.decode(str));

String loginModalToJson(LoginModal data) => json.encode(data.toJson());

class LoginModal {
  bool success;
  String token;
  String message;
  DeviceInfo deviceInfo;
  Member member;
  User user;

  LoginModal({
    required this.success,
    required this.token,
    required this.message,
    required this.deviceInfo,
    required this.member,
    required this.user,
  });

  factory LoginModal.fromJson(Map<String, dynamic> json) => LoginModal(
        success: json["success"],
        token: json["token"],
        message: json["message"],
        deviceInfo: DeviceInfo.fromJson(json["device_info"]),
        member: Member.fromJson(json["member"]),
        user: User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "token": token,
        "message": message,
        "device_info": deviceInfo.toJson(),
        "member": member.toJson(),
        "user": user.toJson(),
      };
}

class DeviceInfo {
  String deviceId;
  String deviceName;
  String deviceType;
  DateTime lastLogin;

  DeviceInfo({
    required this.deviceId,
    required this.deviceName,
    required this.deviceType,
    required this.lastLogin,
  });

  factory DeviceInfo.fromJson(Map<String, dynamic> json) => DeviceInfo(
        deviceId: json["device_id"],
        deviceName: json["device_name"],
        deviceType: json["device_type"],
        lastLogin: DateTime.parse(json["last_login"]),
      );

  Map<String, dynamic> toJson() => {
        "device_id": deviceId,
        "device_name": deviceName,
        "device_type": deviceType,
        "last_login": lastLogin.toIso8601String(),
      };
}

class Member {
  int id;
  String memberId;
  String firstname;
  String lastname;
  String email;
  String status;
  bool isApproved;
  DateTime approvalDate;

  Member({
    required this.id,
    required this.memberId,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.status,
    required this.isApproved,
    required this.approvalDate,
  });

  factory Member.fromJson(Map<String, dynamic> json) => Member(
        id: json["id"],
        memberId: json["member_id"],
        firstname: json["firstname"],
        lastname: json["lastname"],
        email: json["email"],
        status: json["status"],
        isApproved: json["is_approved"],
        approvalDate: DateTime.parse(json["approval_date"].toString()),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "member_id": memberId,
        "firstname": firstname,
        "lastname": lastname,
        "email": email,
        "status": status,
        "is_approved": isApproved,
        "approval_date": approvalDate.toIso8601String(),
      };
}

class User {
  int id;
  String username;
  String email;
  String firstName;
  String lastName;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        username: json["username"],
        email: json["email"],
        firstName: json["first_name"],
        lastName: json["last_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "email": email,
        "first_name": firstName,
        "last_name": lastName,
      };
}
