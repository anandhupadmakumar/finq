// To parse this JSON data, do
//
//     final blogsModal = blogsModalFromJson(jsonString);

import 'dart:convert';

BlogsModal blogsModalFromJson(String str) => BlogsModal.fromJson(json.decode(str));

String blogsModalToJson(BlogsModal data) => json.encode(data.toJson());

class BlogsModal {
    int count;
    dynamic next;
    dynamic previous;
    List<Result> results;

    BlogsModal({
        required this.count,
        required this.next,
        required this.previous,
        required this.results,
    });

    factory BlogsModal.fromJson(Map<String, dynamic> json) => BlogsModal(
        count: json["count"],
        next: json["next"],
        previous: json["previous"],
        results: List<Result>.from(json["results"].map((x) => Result.fromJson(x))),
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
    String slug;
    String description;
    String image;
    int category;
    String isFeatured;
    String status;
    DateTime publishingDate;
    DateTime createdAt;

    Result({
        required this.id,
        required this.title,
        required this.slug,
        required this.description,
        required this.image,
        required this.category,
        required this.isFeatured,
        required this.status,
        required this.publishingDate,
        required this.createdAt,
    });

    factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        title: json["title"],
        slug: json["slug"],
        description: json["description"],
        image: json["image"],
        category: json["category"],
        isFeatured: json["is_featured"],
        status: json["status"],
        publishingDate: DateTime.parse(json["publishing_date"]),
        createdAt: DateTime.parse(json["created_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "slug": slug,
        "description": description,
        "image": image,
        "category": category,
        "is_featured": isFeatured,
        "status": status,
        "publishing_date": publishingDate.toIso8601String(),
        "created_at": createdAt.toIso8601String(),
    };
}
