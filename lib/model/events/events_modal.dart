// To parse this JSON data, do
//
//     final eventModal = eventModalFromJson(jsonString);

import 'dart:convert';

EventModal eventModalFromJson(String str) => EventModal.fromJson(json.decode(str));

String eventModalToJson(EventModal data) => json.encode(data.toJson());

class EventModal {
    int status;
    List<News> news;

    EventModal({
        required this.status,
        required this.news,
    });

    factory EventModal.fromJson(Map<String, dynamic> json) => EventModal(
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
    String title;
    String contant;
    String address;
    DateTime startDate;
    String startTime;
    DateTime endDate;
    String endTime;
    String image;
    dynamic evntPdf;
    String status;
    DateTime createdAt;
    DateTime updatedAt;

    News({
        required this.id,
        required this.title,
        required this.contant,
        required this.address,
        required this.startDate,
        required this.startTime,
        required this.endDate,
        required this.endTime,
        required this.image,
        required this.evntPdf,
        required this.status,
        required this.createdAt,
        required this.updatedAt,
    });

    factory News.fromJson(Map<String, dynamic> json) => News(
        id: json["id"].toString(),
        title: json["title"],
        contant: json["contant"],
        address: json["address"],
        startDate: DateTime.parse(json["start_date"]),
        startTime: json["start_time"],
        endDate: DateTime.parse(json["end_date"]),
        endTime: json["end_time"],
        image: json["image"],
        evntPdf: json["evnt_pdf"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "contant": contant,
        "address": address,
        "start_date": "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
        "start_time": startTime,
        "end_date": "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
        "end_time": endTime,
        "image": image,
        "evnt_pdf": evntPdf,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
    };
}
