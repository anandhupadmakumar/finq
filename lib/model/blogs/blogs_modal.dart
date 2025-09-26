// To parse this JSON data, do
//
//     final blogsModal = blogsModalFromJson(jsonString);

import 'dart:convert';

BlogsModal blogsModalFromJson(String str) =>
    BlogsModal.fromJson(json.decode(str));

String blogsModalToJson(BlogsModal data) => json.encode(data.toJson());

class BlogsModal {
  int status;
  List<News> news;

  BlogsModal({
    required this.status,
    required this.news,
  });

  factory BlogsModal.fromJson(Map<String, dynamic> json) => BlogsModal(
        status: json["status"],
        news: List<News>.from(json["blog"].map((x) => News.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "news": List<dynamic>.from(news.map((x) => x.toJson())),
      };
}

class News {
  String id;
  String title;
  String slug;
  DateTime date;
  String image;
  String description;
  String metaTitle;
  String metaKey;
  String metaDescription;
  String isFeatured;
  String status;
  DateTime createdAt;
  DateTime updatedAt;

  News({
    required this.id,
    required this.title,
    required this.slug,
    required this.date,
    required this.image,
    required this.description,
    required this.metaTitle,
    required this.metaKey,
    required this.metaDescription,
    required this.isFeatured,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory News.fromJson(Map<String, dynamic> json) => News(
        id: json["id"].toString(),
        title: json["title"] ?? '',
        slug: json["slug"] ?? '',
        date: DateTime.parse(json["date"]),
        image: json["image"] ?? '',
        description: json["description"] ?? '',
        metaTitle: json["meta_title"] ?? '',
        metaKey: json["meta_key"] ?? '',
        metaDescription: json["meta_description"] ?? '',
        isFeatured: json["isFeatured"] ?? '',
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "slug": slug,
        "date":
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "image": image,
        "description": description,
        "meta_title": metaTitle,
        "meta_key": metaKey,
        "meta_description": metaDescription,
        "isFeatured": isFeatured,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
