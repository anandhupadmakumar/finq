// To parse this JSON data, do
//
//     final newsModal = newsModalFromJson(jsonString);

import 'dart:convert';

NewsModal newsModalFromJson(String str) => NewsModal.fromJson(json.decode(str));

String newsModalToJson(NewsModal data) => json.encode(data.toJson());

class NewsModal {
  int count;
  dynamic next;
  dynamic previous;
  List<Result> results;

  NewsModal({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory NewsModal.fromJson(Map<String, dynamic> json) => NewsModal(
        count: json["count"],
        next: json["next"],
        previous: json["previous"],
        results:
            List<Result>.from(json["results"].map((x) => Result.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "count": count,
        "next": next,
        "previous": previous,
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
      };
}

class Result {
  int id;
  String title;
  String description;
  String image;
  int categoryId;
  String status;
  DateTime publishedAt;
  DateTime createdAt;

  Result({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.categoryId,
    required this.status,
    required this.publishedAt,
    required this.createdAt,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        image: json["image"],
        categoryId: json["category_id"],
        status: json["status"],
        publishedAt: DateTime.parse(json["published_at"]),
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "image": image,
        "category_id": categoryId,
        "status": status,
        "published_at":
            "${publishedAt.year.toString().padLeft(4, '0')}-${publishedAt.month.toString().padLeft(2, '0')}-${publishedAt.day.toString().padLeft(2, '0')}",
        "created_at": createdAt.toIso8601String(),
      };
}
