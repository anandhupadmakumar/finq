// To parse this JSON data, do
//
//     final quickLinkModal = quickLinkModalFromJson(jsonString);

import 'dart:convert';

QuickLinkModal quickLinkModalFromJson(String str) =>
    QuickLinkModal.fromJson(json.decode(str));

String quickLinkModalToJson(QuickLinkModal data) => json.encode(data.toJson());

class QuickLinkModal {
  int count;
  dynamic next;
  dynamic previous;
  List<Result> results;

  QuickLinkModal({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory QuickLinkModal.fromJson(Map<String, dynamic> json) => QuickLinkModal(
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
  String link;
  String content;
  String status;
  DateTime createdAt;

  Result({
    required this.id,
    required this.title,
    required this.link,
    required this.content,
    required this.status,
    required this.createdAt,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        title: json["title"],
        link: json["link"],
        content: json["content"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "link": link,
        "content": content,
        "status": status,
        "created_at": createdAt.toIso8601String(),
      };
}
