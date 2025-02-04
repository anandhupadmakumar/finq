// To parse this JSON data, do
//
//     final newsLetterModal = newsLetterModalFromJson(jsonString);

import 'dart:convert';

NewsLetterModal newsLetterModalFromJson(String str) =>
    NewsLetterModal.fromJson(json.decode(str));

String newsLetterModalToJson(NewsLetterModal data) =>
    json.encode(data.toJson());

class NewsLetterModal {
  List<Newsletter> newsletter;

  NewsLetterModal({
    required this.newsletter,
  });

  factory NewsLetterModal.fromJson(Map<String, dynamic> json) =>
      NewsLetterModal(
        newsletter: List<Newsletter>.from(
            json["Newsletter"].map((x) => Newsletter.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "Newsletter": List<dynamic>.from(newsletter.map((x) => x.toJson())),
      };
}

class Newsletter {
  String id;
  String title;
  DateTime newsDate;
  String newsPdf;
  String image;
  String status;
  DateTime createdAt;
  DateTime updatedAt;

  Newsletter({
    required this.id,
    required this.title,
    required this.newsDate,
    required this.newsPdf,
    required this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Newsletter.fromJson(Map<String, dynamic> json) => Newsletter(
        id: json["id"].toString(),
        title: json["title"],
        newsDate: DateTime.parse(json["news_date"]),
        newsPdf: json["news_pdf"],
        image: json["image"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "news_date":
            "${newsDate.year.toString().padLeft(4, '0')}-${newsDate.month.toString().padLeft(2, '0')}-${newsDate.day.toString().padLeft(2, '0')}",
        "news_pdf": newsPdf,
        "image": image,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
