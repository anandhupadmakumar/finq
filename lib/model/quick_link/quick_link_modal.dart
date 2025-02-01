// To parse this JSON data, do
//
//     final quickLinkModal = quickLinkModalFromJson(jsonString);

import 'dart:convert';

QuickLinkModal quickLinkModalFromJson(String str) =>
    QuickLinkModal.fromJson(json.decode(str));

String quickLinkModalToJson(QuickLinkModal data) => json.encode(data.toJson());

class QuickLinkModal {
  int status;
  List<News> link;

  QuickLinkModal({
    required this.status,
    required this.link,
  });

  factory QuickLinkModal.fromJson(Map<String, dynamic> json) => QuickLinkModal(
        status: json["status"],
        link: List<News>.from(json["news"].map((x) => News.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "news": List<dynamic>.from(link.map((x) => x.toJson())),
      };
}

class News {
  String id;
  String title;
  String contant;
  String link;
  String status;
  DateTime createdAt;
  DateTime updatedAt;

  News({
    required this.id,
    required this.title,
    required this.contant,
    required this.link,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory News.fromJson(Map<String, dynamic> json) => News(
        id: json["id"].toString(),
        title: json["title"],
        contant: json["contant"],
        link: json["link"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "contant": contant,
        "link": link,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
