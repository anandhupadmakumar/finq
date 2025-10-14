// To parse this JSON data, do
//
//     final profileModal = profileModalFromJson(jsonString);

import 'dart:convert';

ProfileModal profileModalFromJson(String str) =>
    ProfileModal.fromJson(json.decode(str));

String profileModalToJson(ProfileModal data) => json.encode(data.toJson());

class ProfileModal {
  int id;
  User user;
  String firstname;
  String lastname;
  String email;
  String gender;
  DateTime dob;
  String bloodGrp;
  String eduquali;
  String organisation;
  String workfacility;
  String designation;
  DateTime dojoin;
  String totalexp;
  String qphone1;
  String qphone2;
  String qid;
  String qchpnum;
  DateTime qchpexpry;
  String addressInd;
  String indiacontact;
  String interests;
  String image;
  String memberId;
  String status;
  bool isApproved;
  DateTime approvalDate;
  DateTime createdAt;
  DateTime expiredAt;

  ProfileModal({
    required this.id,
    required this.user,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.gender,
    required this.dob,
    required this.bloodGrp,
    required this.eduquali,
    required this.organisation,
    required this.workfacility,
    required this.designation,
    required this.dojoin,
    required this.totalexp,
    required this.qphone1,
    required this.qphone2,
    required this.qid,
    required this.qchpnum,
    required this.qchpexpry,
    required this.addressInd,
    required this.indiacontact,
    required this.interests,
    required this.image,
    required this.memberId,
    required this.status,
    required this.isApproved,
    required this.approvalDate,
    required this.createdAt,
    required this.expiredAt,
  });

  factory ProfileModal.fromJson(Map<String, dynamic> json) => ProfileModal(
        id: json["id"],
        user: User.fromJson(json["user"]),
        firstname: json["firstname"],
        lastname: json["lastname"],
        email: json["email"],
        gender: json["gender"],
        dob: DateTime.parse(json["dob"]),
        bloodGrp: json["blood_grp"],
        eduquali: json["eduquali"],
        organisation: json["organisation"],
        workfacility: json["workfacility"],
        designation: json["designation"],
        dojoin: DateTime.parse(json["dojoin"]),
        totalexp: json["totalexp"],
        qphone1: json["qphone1"],
        qphone2: json["qphone2"],
        qid: json["qid"],
        qchpnum: json["qchpnum"],
        qchpexpry: DateTime.parse(json["qchpexpry"]),
        addressInd: json["address_ind"],
        indiacontact: json["indiacontact"],
        interests: json["interests"],
        image: json["image"],
        memberId: json["member_id"],
        status: json["status"],
        isApproved: json["is_approved"],
        approvalDate: DateTime.parse(json["approval_date"]),
        createdAt: DateTime.parse(json["created_at"]),
        expiredAt: DateTime.parse(json["expired_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user": user.toJson(),
        "firstname": firstname,
        "lastname": lastname,
        "email": email,
        "gender": gender,
        "dob":
            "${dob.year.toString().padLeft(4, '0')}-${dob.month.toString().padLeft(2, '0')}-${dob.day.toString().padLeft(2, '0')}",
        "blood_grp": bloodGrp,
        "eduquali": eduquali,
        "organisation": organisation,
        "workfacility": workfacility,
        "designation": designation,
        "dojoin":
            "${dojoin.year.toString().padLeft(4, '0')}-${dojoin.month.toString().padLeft(2, '0')}-${dojoin.day.toString().padLeft(2, '0')}",
        "totalexp": totalexp,
        "qphone1": qphone1,
        "qphone2": qphone2,
        "qid": qid,
        "qchpnum": qchpnum,
        "qchpexpry":
            "${qchpexpry.year.toString().padLeft(4, '0')}-${qchpexpry.month.toString().padLeft(2, '0')}-${qchpexpry.day.toString().padLeft(2, '0')}",
        "address_ind": addressInd,
        "indiacontact": indiacontact,
        "interests": interests,
        "image": image,
        "member_id": memberId,
        "status": status,
        "is_approved": isApproved,
        "approval_date": approvalDate.toIso8601String(),
        "created_at": createdAt.toIso8601String(),
        "expired_at": expiredAt.toIso8601String(),
      };
}

class User {
  int id;
  String username;
  String email;
  String firstName;
  String lastName;
  bool isStaff;
  bool isActive;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.isStaff,
    required this.isActive,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        username: json["username"],
        email: json["email"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        isStaff: json["is_staff"],
        isActive: json["is_active"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "email": email,
        "first_name": firstName,
        "last_name": lastName,
        "is_staff": isStaff,
        "is_active": isActive,
      };
}
