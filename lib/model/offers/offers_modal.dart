// To parse this JSON data, do
//
//     final offersModal = offersModalFromJson(jsonString);

import 'dart:convert';

OffersModal offersModalFromJson(String str) => OffersModal.fromJson(json.decode(str));

String offersModalToJson(OffersModal data) => json.encode(data.toJson());

class OffersModal {
    String status;
    List<Offer> offers;

    OffersModal({
        required this.status,
        required this.offers,
    });

    factory OffersModal.fromJson(Map<String, dynamic> json) => OffersModal(
        status: json["status"].toString(),
        offers: List<Offer>.from(json["offers"].map((x) => Offer.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "offers": List<dynamic>.from(offers.map((x) => x.toJson())),
    };
}

class Offer {
    String id;
    String categoryId;
    String categoryName;
    String image;
    String details;
    DateTime startDate;
    DateTime endDate;
    String status;
    DateTime createdAt;
    DateTime updatedAt;

    Offer({
        required this.id,
        required this.categoryId,
        required this.categoryName,
        required this.image,
        required this.details,
        required this.startDate,
        required this.endDate,
        required this.status,
        required this.createdAt,
        required this.updatedAt,
    });

    factory Offer.fromJson(Map<String, dynamic> json) => Offer(
        id: json["id"].toString(),
        categoryId: json["category_id"],
        categoryName: json["category_name"],
        image: json["image"],
        details: json["details"],
        startDate: DateTime.parse(json["start_date"]),
        endDate: DateTime.parse(json["end_date"]),
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "category_id": categoryId,
        "category_name": categoryName,
        "image": image,
        "details": details,
        "start_date": "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
        "end_date": "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
    };
}
