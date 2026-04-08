// To parse this JSON data, do
//
//     final galleryModal = galleryModalFromJson(jsonString);

import 'dart:convert';

GalleryModal galleryModalFromJson(String str) => GalleryModal.fromJson(json.decode(str));

String galleryModalToJson(GalleryModal data) => json.encode(data.toJson());

class GalleryModal {
    int count;
    dynamic next;
    dynamic previous;
    List<Result> results;

    GalleryModal({
        required this.count,
        required this.next,
        required this.previous,
        required this.results,
    });

    factory GalleryModal.fromJson(Map<String, dynamic> json) => GalleryModal(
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
    String description;
    String mainPhoto;
    dynamic mediaLink;
    dynamic videoUrl;
    String status;
    DateTime date;
    DateTime createdAt;

    Result({
        required this.id,
        required this.title,
        required this.description,
        required this.mainPhoto,
        required this.mediaLink,
        required this.videoUrl,
        required this.status,
        required this.date,
        required this.createdAt,
    });

    factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        mainPhoto: json["main_photo"],
        mediaLink: json["media_link"],
        videoUrl: json["video_url"],
        status: json["status"],
        date: DateTime.parse(json["date"]),
        createdAt: DateTime.parse(json["created_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "main_photo": mainPhoto,
        "media_link": mediaLink,
        "video_url": videoUrl,
        "status": status,
        "date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "created_at": createdAt.toIso8601String(),
    };

    bool get isVideo {
    final urlStr = (videoUrl ?? mediaLink ?? mainPhoto).toString().toLowerCase();
    
    bool isYoutube = urlStr.contains('youtube.com') || urlStr.contains('youtu.be');

    return isYoutube || 
        urlStr.endsWith('.mp4') ||
        urlStr.endsWith('.mov') ||
        urlStr.endsWith('.avi') ||
        urlStr.endsWith('.mkv') ||
        urlStr.endsWith('.webm');
  }

  /// Get final media URL
  String get url {
    return (videoUrl ?? mediaLink ?? mainPhoto).toString();
  }
}
