// To parse this JSON data, do
//
//     final eventCommentListModel = eventCommentListModelFromJson(jsonString);

import 'dart:convert';

EventCommentListModel eventCommentListModelFromJson(String str) => EventCommentListModel.fromJson(json.decode(str));

String eventCommentListModelToJson(EventCommentListModel data) => json.encode(data.toJson());

class EventCommentListModel {
    int count;
    dynamic next;
    dynamic previous;
    List<Result> results;

    EventCommentListModel({
        required this.count,
        required this.next,
        required this.previous,
        required this.results,
    });

    factory EventCommentListModel.fromJson(Map<String, dynamic> json) => EventCommentListModel(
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
    int event;
    String name;
    String email;
    String message;
    DateTime createdAt;

    Result({
        required this.id,
        required this.event,
        required this.name,
        required this.email,
        required this.message,
        required this.createdAt,
    });

    factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        event: json["event"],
        name: json["name"],
        email: json["email"],
        message: json["message"],
        createdAt: DateTime.parse(json["created_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "event": event,
        "name": name,
        "email": email,
        "message": message,
        "created_at": createdAt.toIso8601String(),
    };
}
