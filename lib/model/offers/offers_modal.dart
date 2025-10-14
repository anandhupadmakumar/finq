// To parse this JSON data, do
//
//     final offersModal = offersModalFromJson(jsonString);

import 'dart:convert';

OffersModal offersModalFromJson(String str) =>
    OffersModal.fromJson(json.decode(str));

String offersModalToJson(OffersModal data) => json.encode(data.toJson());

class OffersModal {
  bool success;
  List<Datum> data;
  Meta meta;

  OffersModal({
    required this.success,
    required this.data,
    required this.meta,
  });

  factory OffersModal.fromJson(Map<String, dynamic> json) => OffersModal(
        success: json["success"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        meta: Meta.fromJson(json["meta"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "meta": meta.toJson(),
      };
}

class Datum {
  int id;
  String title;
  String description;
  DateTime startDate;
  DateTime endDate;
  String image;
  int category;
  String categoryName;
  String status;
  DateTime createdAt;
  DateTime updatedAt;

  Datum({
    required this.id,
    required this.title,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.image,
    required this.category,
    required this.categoryName,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        startDate: DateTime.parse(json["start_date"]),
        endDate: DateTime.parse(json["end_date"]),
        image: json["image"],
        category: json["category"],
        categoryName: json["category_name"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "start_date":
            "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
        "end_date":
            "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
        "image": image,
        "category": category,
        "category_name": categoryName,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class Meta {
  int totalOffers;
  int page;
  int pageSize;
  int totalPages;
  bool hasNext;
  bool hasPrevious;

  Meta({
    required this.totalOffers,
    required this.page,
    required this.pageSize,
    required this.totalPages,
    required this.hasNext,
    required this.hasPrevious,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        totalOffers: json["total_offers"],
        page: json["page"],
        pageSize: json["page_size"],
        totalPages: json["total_pages"],
        hasNext: json["has_next"],
        hasPrevious: json["has_previous"],
      );

  Map<String, dynamic> toJson() => {
        "total_offers": totalOffers,
        "page": page,
        "page_size": pageSize,
        "total_pages": totalPages,
        "has_next": hasNext,
        "has_previous": hasPrevious,
      };
}
