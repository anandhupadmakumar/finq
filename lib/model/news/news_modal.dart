// To parse this JSON data, do
//
//     final newsModal = newsModalFromJson(jsonString);

import 'dart:convert';

NewsModal newsModalFromJson(String str) => NewsModal.fromJson(json.decode(str));

String newsModalToJson(NewsModal data) => json.encode(data.toJson());

class NewsModal {
  int status;
  List<News> news;

  NewsModal({
    required this.status,
    required this.news,
  });

  factory NewsModal.fromJson(Map<String, dynamic> json) => NewsModal(
        status: json["status"],
        news: List<News>.from(json["news"].map((x) => News.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "news": List<dynamic>.from(news.map((x) => x.toJson())),
      };
}

class News {
  String id;
  String categoryName;
  String title;
  String image;
  String contant;
  DateTime date;
  String status;
  DateTime createdAt;
  DateTime updatedAt;

  News({
    required this.id,
    required this.categoryName,
    required this.title,
    required this.image,
    required this.contant,
    required this.date,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory News.fromJson(Map<String, dynamic> json) => News(
        id: json["id"].toString(),
        categoryName: json["category_name"],
        title: json["title"],
        image: json["image"],
        contant: json["contant"],
        date: DateTime.parse(json["date"]),
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "category_name": categoryName,
        "title": title,
        "image": image,
        "contant": contant,
        "date":
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
