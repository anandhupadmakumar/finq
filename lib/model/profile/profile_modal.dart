// To parse this JSON data, do
//
//     final profileModal = profileModalFromJson(jsonString);

import 'dart:convert';

ProfileModal profileModalFromJson(String str) => ProfileModal.fromJson(json.decode(str));

String profileModalToJson(ProfileModal data) => json.encode(data.toJson());

class ProfileModal {
    int status;
    Profile profile;

    ProfileModal({
        required this.status,
        required this.profile,
    });

    factory ProfileModal.fromJson(Map<String, dynamic> json) => ProfileModal(
        status: json["status"],
        profile: Profile.fromJson(json["news"]),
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
    DateTime dob;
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
    DateTime qchpexpry;
    dynamic indiacontact;
    String eduquali;
    String designation;
    dynamic dojoin;
    String totalexp;
    String interest;
    DateTime regdate;
    String photo;
    String finqid;
    dynamic status;
    DateTime createdAt;
    DateTime updatedAt;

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
    });

    factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        id: json["id"].toString(),
        userId: json["user_id"],
        firstname: json["firstname"],
        lastname: json["lastname"],
        dob: DateTime.parse(json["dob"]),
        email: json["email"],
        gender: json["gender"],
        bloodGrp: json["blood_grp"],
        qid: json["qid"],
        addressind: json["addressind"],
        organisation: json["organisation"],
        workfacility: json["workfacility"],
        qphone1: json["qphone1"],
        qphone2: json["qphone2"],
        qchpnum: json["qchpnum"],
        qchpexpry: DateTime.parse(json["qchpexpry"]),
        indiacontact: json["indiacontact"],
        eduquali: json["eduquali"],
        designation: json["designation"],
        dojoin: json["dojoin"],
        totalexp: json["totalexp"],
        interest: json["interest"],
        regdate: DateTime.parse(json["regdate"]),
        photo: json["photo"],
        finqid: json["finqid"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "firstname": firstname,
        "lastname": lastname,
        "dob": "${dob.year.toString().padLeft(4, '0')}-${dob.month.toString().padLeft(2, '0')}-${dob.day.toString().padLeft(2, '0')}",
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
        "qchpexpry": "${qchpexpry.year.toString().padLeft(4, '0')}-${qchpexpry.month.toString().padLeft(2, '0')}-${qchpexpry.day.toString().padLeft(2, '0')}",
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
