// To parse this JSON data, do
//
//     final newsLetterModal = newsLetterModalFromJson(jsonString);

import 'dart:convert';

NewsLetterModal newsLetterModalFromJson(String str) =>
    NewsLetterModal.fromJson(json.decode(str));

String newsLetterModalToJson(NewsLetterModal data) =>
    json.encode(data.toJson());

class NewsLetterModal {
  int count;
  dynamic next;
  dynamic previous;
  List<Result> results;

  NewsLetterModal({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory NewsLetterModal.fromJson(Map<String, dynamic> json) =>
      NewsLetterModal(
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
  String newsImage;
  String newsPdf;
  String status;
  DateTime date;
  DateTime createdAt;

  Result({
    required this.id,
    required this.title,
    required this.newsImage,
    required this.newsPdf,
    required this.status,
    required this.date,
    required this.createdAt,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        title: json["title"],
        newsImage: json["news_image"],
        newsPdf: json["news_pdf"],
        status: json["status"],
        date: DateTime.parse(json["date"]),
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "news_image": newsImage,
        "news_pdf": newsPdf,
        "status": status,
        "date":
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "created_at": createdAt.toIso8601String(),
      };
}
