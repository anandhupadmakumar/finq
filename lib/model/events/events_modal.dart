// To parse this JSON data, do
//
//     final eventModal = eventModalFromJson(jsonString);

import 'dart:convert';

EventModal eventModalFromJson(String str) =>
    EventModal.fromJson(json.decode(str));

String eventModalToJson(EventModal data) => json.encode(data.toJson());

class EventModal {
  int count;
  dynamic next;
  dynamic previous;
  List<Result> results;

  EventModal({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory EventModal.fromJson(Map<String, dynamic> json) => EventModal(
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
  String slug;
  String description;
  DateTime startDate;
  DateTime endDate;
  String startTime;
  String endTime;
  String location;
  String image;
  DateTime createdAt;

  Result({
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.startTime,
    required this.endTime,
    required this.location,
    required this.image,
    required this.createdAt,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        title: json["title"],
        slug: json["slug"],
        description: json["description"],
        startDate: DateTime.parse(json["start_date"]),
        endDate: DateTime.parse(json["end_date"]),
        startTime: json["start_time"],
        endTime: json["end_time"],
        location: json["location"],
        image: json["image"],
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "slug": slug,
        "description": description,
        "start_date":
            "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
        "end_date":
            "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
        "start_time": startTime,
        "end_time": endTime,
        "location": location,
        "image": image,
        "created_at": createdAt.toIso8601String(),
      };
}
