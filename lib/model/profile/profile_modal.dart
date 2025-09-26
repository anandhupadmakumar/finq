// To parse this JSON data, do
//
//     final profileModal = profileModalFromJson(jsonString);

import 'dart:convert';

ProfileModal profileModalFromJson(String str) =>
    ProfileModal.fromJson(json.decode(str));

String profileModalToJson(ProfileModal data) => json.encode(data.toJson());

class ProfileModal {
  int status;
  Profile profile;
  String? image;

  ProfileModal({
    required this.status,
    required this.profile,
    required this.image,
  });

  factory ProfileModal.fromJson(Map<String, dynamic> json) => ProfileModal(
        status: json["status"],
        profile: Profile.fromJson(json["userData"]),
        image: json["image"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "news": profile.toJson(),
      };
}

class Profile {
  String id;
  String userId;
  String firstname;
  String lastname;
  dynamic dob;
  String email;
  String gender;
  String bloodGrp;
  String qid;
  dynamic addressind;
  String organisation;
  String workfacility;
  String qphone1;
  dynamic qphone2;
  String qchpnum;
  dynamic qchpexpry;
  dynamic indiacontact;
  String eduquali;
  String designation;
  dynamic dojoin;
  String totalexp;
  String interest;
  dynamic regdate;
  String photo;
  String finqid;
  dynamic status;
  dynamic createdAt;
  dynamic updatedAt;

  String idcardExpiry;

  Profile({
    required this.id,
    required this.userId,
    required this.firstname,
    required this.lastname,
    required this.dob,
    required this.email,
    required this.gender,
    required this.bloodGrp,
    required this.qid,
    required this.addressind,
    required this.organisation,
    required this.workfacility,
    required this.qphone1,
    required this.qphone2,
    required this.qchpnum,
    required this.qchpexpry,
    required this.indiacontact,
    required this.eduquali,
    required this.designation,
    required this.dojoin,
    required this.totalexp,
    required this.interest,
    required this.regdate,
    required this.photo,
    required this.finqid,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.idcardExpiry,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        id: json["id"]?.toString() ?? '',
        userId: json["user_id"] ?? '',
        firstname: json["firstname"] ?? '',
        lastname: json["lastname"] ?? '',
        dob: json["dob"] != null ? DateTime.tryParse(json["dob"]) : null,
        email: json["email"] ?? '',
        gender: json["gender"] ?? '',
        bloodGrp: json["blood_grp"] ?? '',
        qid: json["qid"] ?? '',
        addressind: json["addressind"] ?? '',
        organisation: json["organisation"] ?? '',
        workfacility: json["workfacility"] ?? '',
        qphone1: json["qphone1"] ?? '',
        qphone2: json["qphone2"] ?? '',
        qchpnum: json["qchpnum"] ?? '',
        qchpexpry: json["qchpexpry"] != null
            ? DateTime.tryParse(json["qchpexpry"])
            : null,
        indiacontact: json["indiacontact"] ?? '',
        eduquali: json["eduquali"] ?? '',
        designation: json["designation"] ?? '',
        dojoin: json["dojoin"] ?? '',
        totalexp: json["totalexp"] ?? '',
        interest: json["interest"] ?? '',
        regdate:
            json["regdate"] != null ? DateTime.tryParse(json["regdate"]) : null,
        photo: json["image"] ?? '',
        finqid: json["finqid"] ?? '',
        status: json["status"].toString() ,
        createdAt: json["created_at"] != null
            ? DateTime.tryParse(json["created_at"])
            : null,
        updatedAt: json["updated_at"] != null
            ? DateTime.tryParse(json["updated_at"])
            : null,

            idcardExpiry: json['expiry_date'].toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "firstname": firstname,
        "lastname": lastname,
        "dob":
            "${dob.year.toString().padLeft(4, '0')}-${dob.month.toString().padLeft(2, '0')}-${dob.day.toString().padLeft(2, '0')}",
        "email": email,
        "gender": gender,
        "blood_grp": bloodGrp,
        "qid": qid,
        "addressind": addressind,
        "organisation": organisation,
        "workfacility": workfacility,
        "qphone1": qphone1,
        "qphone2": qphone2,
        "qchpnum": qchpnum,
        "qchpexpry":
            "${qchpexpry.year.toString().padLeft(4, '0')}-${qchpexpry.month.toString().padLeft(2, '0')}-${qchpexpry.day.toString().padLeft(2, '0')}",
        "indiacontact": indiacontact,
        "eduquali": eduquali,
        "designation": designation,
        "dojoin": dojoin,
        "totalexp": totalexp,
        "interest": interest,
        "regdate": regdate.toIso8601String(),
        "photo": photo,
        "finqid": finqid,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
