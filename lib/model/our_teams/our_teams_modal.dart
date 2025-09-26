// To parse this JSON data, do
//
//     final teamsModal = teamsModalFromJson(jsonString);

import 'dart:convert';

TeamsModal teamsModalFromJson(String str) =>
    TeamsModal.fromJson(json.decode(str));

String teamsModalToJson(TeamsModal data) => json.encode(data.toJson());

class TeamsModal {
  List<President> presidents;
  List<Founder> founders;
  List<Year> years;

  TeamsModal({
    required this.years,
    required this.presidents,
    required this.founders,
  });

  factory TeamsModal.fromJson(Map<String, dynamic> json) => TeamsModal(
        years: List<Year>.from(json["year"].map((x) => Year.fromJson(x))),
        presidents: List<President>.from(
            json["presidents"].map((x) => President.fromJson(x))),
        founders: List<Founder>.from(
            json["founders"].map((x) => Founder.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "presidents": List<dynamic>.from(presidents.map((x) => x.toJson())),
        "founders": List<dynamic>.from(founders.map((x) => x.toJson())),
      };
}

class Founder {
  String id;
  String name;
  String image;
  DateTime createdAt;
  DateTime updatedAt;

  Founder({
    required this.id,
    required this.name,
    required this.image,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Founder.fromJson(Map<String, dynamic> json) => Founder(
        id: json["id"].toString(),
        name: json["name"],
        image: json["image"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class Year {
  String id;
  String name;
  String image;
  DateTime createdAt;
  DateTime updatedAt;

  Year({
    required this.id,
    required this.name,
    required this.image,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Year.fromJson(Map<String, dynamic> json) => Year(
        id: json["id"].toString(),
        name: json["title"],
        image: json["image"] ?? '',
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class President {
  String id;
  String name;
  String position;
  DateTime tentureStart;
  DateTime tentureEnd;
  String image;
  dynamic bio;
  DateTime createdAt;
  DateTime updatedAt;

  President({
    required this.id,
    required this.name,
    required this.position,
    required this.tentureStart,
    required this.tentureEnd,
    required this.image,
    required this.bio,
    required this.createdAt,
    required this.updatedAt,
  });

  factory President.fromJson(Map<String, dynamic> json) => President(
        id: json["id"].toString(),
        name: json["name"],
        position: json["position"],
        tentureStart: DateTime.parse(json["tenture_start"]),
        tentureEnd: json["tenture_end"] == null
            ? DateTime.now()
            : DateTime.parse(json["tenture_end"]),
        image: json["image"],
        bio: json["bio"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "position": position,
        "tenture_start":
            "${tentureStart.year.toString().padLeft(4, '0')}-${tentureStart.month.toString().padLeft(2, '0')}-${tentureStart.day.toString().padLeft(2, '0')}",
        "tenture_end":
            "${tentureEnd!.year.toString().padLeft(4, '0')}-${tentureEnd!.month.toString().padLeft(2, '0')}-${tentureEnd!.day.toString().padLeft(2, '0')}",
        "image": image,
        "bio": bio,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
