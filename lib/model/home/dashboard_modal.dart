// To parse this JSON data, do
//
//     final dashBoardModal = dashBoardModalFromJson(jsonString);

import 'dart:convert';

DashBoardModal dashBoardModalFromJson(String str) =>
    DashBoardModal.fromJson(json.decode(str));

String dashBoardModalToJson(DashBoardModal data) => json.encode(data.toJson());

class DashBoardModal {
  Users users;
  Events events;
  List<News> news;
  int offers;
  int blog;
  List<Gallery> galleries;

  DashBoardModal({
    required this.users,
    required this.events,
    required this.news,
    required this.offers,
    required this.blog,
    required this.galleries,
  });

  factory DashBoardModal.fromJson(Map<String, dynamic> json) => DashBoardModal(
        users: Users.fromJson(json["users"]),
        events: Events.fromJson(json["events"]),
        news: List<News>.from(json["News"].map((x) => News.fromJson(x))),
        offers: json["offers"],
        blog: json["blog"],
        galleries: List<Gallery>.from(
            json["galleries"].map((x) => Gallery.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "users": users.toJson(),
        "events": events.toJson(),
        "News": List<dynamic>.from(news.map((x) => x.toJson())),
        "offers": offers,
        "blog": blog,
        "galleries": List<dynamic>.from(galleries.map((x) => x.toJson())),
      };
}

class Events {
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

  Events({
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

  factory Events.fromJson(Map<String, dynamic> json) => Events(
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
        "start_date":
            "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
        "start_time": startTime,
        "end_date":
            "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
        "end_time": endTime,
        "image": image,
        "evnt_pdf": evntPdf,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class Gallery {
  String title;
  String image;

  Gallery({
    required this.title,
    required this.image,
  });

  factory Gallery.fromJson(Map<String, dynamic> json) => Gallery(
        title: json["title"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "image": image,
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

class Users {
  String finqid;
  String photo;

  Users({
    required this.finqid,
    required this.photo,
  });

  factory Users.fromJson(Map<String, dynamic> json) => Users(
        finqid: json["finqid"],
        photo: json["photo"],
      );

  Map<String, dynamic> toJson() => {
        "finqid": finqid,
        "photo": photo,
      };
}
