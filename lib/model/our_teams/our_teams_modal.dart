// To parse this JSON data, do
//
//     final teamsModal = teamsModalFromJson(jsonString);

import 'dart:convert';

TeamsModal teamsModalFromJson(String str) => TeamsModal.fromJson(json.decode(str));

String teamsModalToJson(TeamsModal data) => json.encode(data.toJson());

class TeamsModal {
    bool success;
    Data data;
    Meta meta;

    TeamsModal({
        required this.success,
        required this.data,
        required this.meta,
    });

    factory TeamsModal.fromJson(Map<String, dynamic> json) => TeamsModal(
        success: json["success"],
        data: Data.fromJson(json["data"]),
        meta: Meta.fromJson(json["meta"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "data": data.toJson(),
        "meta": meta.toJson(),
    };
}

class Data {
    List<Founder> founders;
    List<Leader> currentLeaders;
    List<Leader> allLeaders;
    List<YearWiseLeader> yearWiseLeaders;

    Data({
        required this.founders,
        required this.currentLeaders,
        required this.allLeaders,
        required this.yearWiseLeaders,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        founders: List<Founder>.from(json["founders"].map((x) => Founder.fromJson(x))),
        currentLeaders: List<Leader>.from(json["current_leaders"].map((x) => Leader.fromJson(x))),
        allLeaders: List<Leader>.from(json["all_leaders"].map((x) => Leader.fromJson(x))),
        yearWiseLeaders: List<YearWiseLeader>.from(json["year_wise_leaders"].map((x) => YearWiseLeader.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "founders": List<dynamic>.from(founders.map((x) => x.toJson())),
        "current_leaders": List<dynamic>.from(currentLeaders.map((x) => x.toJson())),
        "all_leaders": List<dynamic>.from(allLeaders.map((x) => x.toJson())),
        "year_wise_leaders": List<dynamic>.from(yearWiseLeaders.map((x) => x.toJson())),
    };
}

class Leader {
    int id;
    String title;
    String position;
    String image;
    DateTime tentureStartDate;
    DateTime tentureEndDate;
    String biodata;

    Leader({
        required this.id,
        required this.title,
        required this.position,
        required this.image,
        required this.tentureStartDate,
        required this.tentureEndDate,
        required this.biodata,
    });

    factory Leader.fromJson(Map<String, dynamic> json) => Leader(
        id: json["id"],
        title: json["title"],
        position: json["position"],
        image: json["image"],
        tentureStartDate: DateTime.parse(json["tenture_start_date"]),
        tentureEndDate: DateTime.parse(json["tenture_end_date"]),
        biodata: json["biodata"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "position": position,
        "image": image,
        "tenture_start_date": "${tentureStartDate.year.toString().padLeft(4, '0')}-${tentureStartDate.month.toString().padLeft(2, '0')}-${tentureStartDate.day.toString().padLeft(2, '0')}",
        "tenture_end_date": "${tentureEndDate.year.toString().padLeft(4, '0')}-${tentureEndDate.month.toString().padLeft(2, '0')}-${tentureEndDate.day.toString().padLeft(2, '0')}",
        "biodata": biodata,
    };
}

class Founder {
    int id;
    String name;
    String image;
    String status;
    DateTime createdAt;
    DateTime updatedAt;

    Founder({
        required this.id,
        required this.name,
        required this.image,
        required this.status,
        required this.createdAt,
        required this.updatedAt,
    });

    factory Founder.fromJson(Map<String, dynamic> json) => Founder(
        id: json["id"],
        name: json["name"],
        image: json["image"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
    };
}

class YearWiseLeader {
    int id;
    String title;
    String image;
    DateTime updatedAt;

    YearWiseLeader({
        required this.id,
        required this.title,
        required this.image,
        required this.updatedAt,
    });

    factory YearWiseLeader.fromJson(Map<String, dynamic> json) => YearWiseLeader(
        id: json["id"],
        title: json["title"],
        image: json["image"],
        updatedAt: DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "image": image,
        "updated_at": updatedAt.toIso8601String(),
    };
}

class Meta {
    int totalFounders;
    int totalCurrentLeaders;
    int totalAllLeaders;
    int totalYearWiseLeaders;

    Meta({
        required this.totalFounders,
        required this.totalCurrentLeaders,
        required this.totalAllLeaders,
        required this.totalYearWiseLeaders,
    });

    factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        totalFounders: json["total_founders"],
        totalCurrentLeaders: json["total_current_leaders"],
        totalAllLeaders: json["total_all_leaders"],
        totalYearWiseLeaders: json["total_year_wise_leaders"],
    );

    Map<String, dynamic> toJson() => {
        "total_founders": totalFounders,
        "total_current_leaders": totalCurrentLeaders,
        "total_all_leaders": totalAllLeaders,
        "total_year_wise_leaders": totalYearWiseLeaders,
    };
}
