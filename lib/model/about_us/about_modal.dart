// To parse this JSON data, do
//
//     final aboutModal = aboutModalFromJson(jsonString);

import 'dart:convert';

AboutModal aboutModalFromJson(String str) =>
    AboutModal.fromJson(json.decode(str));

String aboutModalToJson(AboutModal data) => json.encode(data.toJson());

class AboutModal {
  List<About> about;

  AboutModal({
    required this.about,
  });

  factory AboutModal.fromJson(Map<String, dynamic> json) => AboutModal(
        about: List<About>.from(json["About"].map((x) => About.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "About": List<dynamic>.from(about.map((x) => x.toJson())),
      };
}

class About {
  String id;
  String history;
  String vision;
  String mission;
  String objective;
  DateTime createdAt;
  DateTime updatedAt;

  About({
    required this.id,
    required this.history,
    required this.vision,
    required this.mission,
    required this.objective,
    required this.createdAt,
    required this.updatedAt,
  });

  factory About.fromJson(Map<String, dynamic> json) => About(
        id: json["id"].toString(),
        history: json["history"],
        vision: json["vision"],
        mission: json["mission"],
        objective: json["objective"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "history": history,
        "vision": vision,
        "mission": mission,
        "objective": objective,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
