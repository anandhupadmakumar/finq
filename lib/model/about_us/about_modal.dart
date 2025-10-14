import 'dart:convert';

AboutUsModel aboutUsModelFromJson(String str) => AboutUsModel.fromJson(json.decode(str));

String aboutUsModelToJson(AboutUsModel data) => json.encode(data.toJson());

class AboutUsModel {
  bool success;
  AboutData data;

  AboutUsModel({
    required this.success,
    required this.data,
  });

  factory AboutUsModel.fromJson(Map<String, dynamic> json) => AboutUsModel(
        success: json["success"],
        data: AboutData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data.toJson(),
      };
}

class AboutData {
  String title;
  String history;
  String vision;
  String mission;
  List<String> objectives;
  ContactInfo contactInfo;

  AboutData({
    required this.title,
    required this.history,
    required this.vision,
    required this.mission,
    required this.objectives,
    required this.contactInfo,
  });

  factory AboutData.fromJson(Map<String, dynamic> json) => AboutData(
        title: json["title"],
        history: json["history"],
        vision: json["vision"],
        mission: json["mission"],
        objectives: List<String>.from(json["objectives"]),
        contactInfo: ContactInfo.fromJson(json["contact_info"]),
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "history": history,
        "vision": vision,
        "mission": mission,
        "objectives": List<dynamic>.from(objectives.map((x) => x)),
        "contact_info": contactInfo.toJson(),
      };
}

class ContactInfo {
  String email;
  String website;
  String address;
  String established;

  ContactInfo({
    required this.email,
    required this.website,
    required this.address,
    required this.established,
  });

  factory ContactInfo.fromJson(Map<String, dynamic> json) => ContactInfo(
        email: json["email"],
        website: json["website"],
        address: json["address"],
        established: json["established"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "website": website,
        "address": address,
        "established": established,
      };
}
