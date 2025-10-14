// To parse this JSON data, do
//
//     final dashboardModel = dashboardModelFromJson(jsonString);

import 'dart:convert';

DashboardModel dashboardModelFromJson(String str) =>
    DashboardModel.fromJson(json.decode(str));

String dashboardModelToJson(DashboardModel data) => json.encode(data.toJson());

class DashboardModel {
  bool success;
  Member member;
  DashboardData dashboardData;
  Statistics statistics;

  DashboardModel({
    required this.success,
    required this.member,
    required this.dashboardData,
    required this.statistics,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) => DashboardModel(
        success: json["success"],
        member: Member.fromJson(json["member"]),
        dashboardData: DashboardData.fromJson(json["dashboard_data"]),
        statistics: Statistics.fromJson(json["statistics"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "member": member.toJson(),
        "dashboard_data": dashboardData.toJson(),
        "statistics": statistics.toJson(),
      };
}

class DashboardData {
  List<RecentEvent> recentEvents;
  List<RecentNew> recentNews;
  List<RecentBlog> recentBlogs;
  List<GalleryItem> galleryItems;
  List<Newsletter> newsletters;
  List<QuickLink> quickLinks;
  Advertisement advertisement;

  DashboardData({
    required this.recentEvents,
    required this.recentNews,
    required this.recentBlogs,
    required this.galleryItems,
    required this.newsletters,
    required this.quickLinks,
    required this.advertisement,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) => DashboardData(
        recentEvents: List<RecentEvent>.from(
            json["recent_events"].map((x) => RecentEvent.fromJson(x))),
        recentNews: List<RecentNew>.from(
            json["recent_news"].map((x) => RecentNew.fromJson(x))),
        recentBlogs: List<RecentBlog>.from(
            json["recent_blogs"].map((x) => RecentBlog.fromJson(x))),
        galleryItems: List<GalleryItem>.from(
            json["gallery_items"].map((x) => GalleryItem.fromJson(x))),
        newsletters: List<Newsletter>.from(
            json["newsletters"].map((x) => Newsletter.fromJson(x))),
        quickLinks: List<QuickLink>.from(
            json["quick_links"].map((x) => QuickLink.fromJson(x))),
        advertisement: Advertisement.fromJson(json["advertisement"]),
      );

  Map<String, dynamic> toJson() => {
        "recent_events":
            List<dynamic>.from(recentEvents.map((x) => x.toJson())),
        "recent_news": List<dynamic>.from(recentNews.map((x) => x.toJson())),
        "recent_blogs": List<dynamic>.from(recentBlogs.map((x) => x.toJson())),
        "gallery_items":
            List<dynamic>.from(galleryItems.map((x) => x.toJson())),
        "newsletters": List<dynamic>.from(newsletters.map((x) => x.toJson())),
        "quick_links": List<dynamic>.from(quickLinks.map((x) => x.toJson())),
        "advertisement": advertisement.toJson(),
      };
}

class Advertisement {
  int id;
  String title;
  String image;
  String isFeatured;
  String description;
  DateTime startDate;
  DateTime endDate;
  String status;
  DateTime createdAt;

  Advertisement({
    required this.id,
    required this.title,
    required this.image,
    required this.isFeatured,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.createdAt,
  });

  factory Advertisement.fromJson(Map<String, dynamic> json) => Advertisement(
        id: json["id"],
        title: json["title"],
        image: json["image"],
        isFeatured: json["is_featured"],
        description: json["description"],
        startDate: DateTime.parse(json["start_date"]),
        endDate: DateTime.parse(json["end_date"]),
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "image": image,
        "is_featured": isFeatured,
        "description": description,
        "start_date":
            "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
        "end_date":
            "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
        "status": status,
        "created_at": createdAt.toIso8601String(),
      };
}

class GalleryItem {
  int id;
  String title;
  String description;
  String mainPhoto;
  dynamic mediaLink;
  dynamic videoUrl;
  String status;
  DateTime date;
  DateTime createdAt;

  GalleryItem({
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

  factory GalleryItem.fromJson(Map<String, dynamic> json) => GalleryItem(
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
        "date":
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "created_at": createdAt.toIso8601String(),
      };
}

class Newsletter {
  int id;
  String title;
  String newsImage;
  String newsPdf;
  String status;
  DateTime date;
  DateTime createdAt;

  Newsletter({
    required this.id,
    required this.title,
    required this.newsImage,
    required this.newsPdf,
    required this.status,
    required this.date,
    required this.createdAt,
  });

  factory Newsletter.fromJson(Map<String, dynamic> json) => Newsletter(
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

class QuickLink {
  int id;
  String title;
  String link;
  String content;
  String status;
  DateTime createdAt;

  QuickLink({
    required this.id,
    required this.title,
    required this.link,
    required this.content,
    required this.status,
    required this.createdAt,
  });

  factory QuickLink.fromJson(Map<String, dynamic> json) => QuickLink(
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

class RecentBlog {
  int id;
  String title;
  String slug;
  String description;
  String image;
  int category;
  String isFeatured;
  String status;
  DateTime publishingDate;
  DateTime createdAt;

  RecentBlog({
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    required this.image,
    required this.category,
    required this.isFeatured,
    required this.status,
    required this.publishingDate,
    required this.createdAt,
  });

  factory RecentBlog.fromJson(Map<String, dynamic> json) => RecentBlog(
        id: json["id"],
        title: json["title"],
        slug: json["slug"],
        description: json["description"],
        image: json["image"],
        category: json["category"],
        isFeatured: json["is_featured"],
        status: json["status"],
        publishingDate: DateTime.parse(json["publishing_date"]),
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "slug": slug,
        "description": description,
        "image": image,
        "category": category,
        "is_featured": isFeatured,
        "status": status,
        "publishing_date": publishingDate.toIso8601String(),
        "created_at": createdAt.toIso8601String(),
      };
}

class RecentEvent {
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

  RecentEvent({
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

  factory RecentEvent.fromJson(Map<String, dynamic> json) => RecentEvent(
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

class RecentNew {
  int id;
  String title;
  String description;
  String image;
  int categoryId;
  String status;
  DateTime publishedAt;
  DateTime createdAt;

  RecentNew({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.categoryId,
    required this.status,
    required this.publishedAt,
    required this.createdAt,
  });

  factory RecentNew.fromJson(Map<String, dynamic> json) => RecentNew(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        image: json["image"],
        categoryId: json["category_id"],
        status: json["status"],
        publishedAt: DateTime.parse(json["published_at"]),
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "image": image,
        "category_id": categoryId,
        "status": status,
        "published_at":
            "${publishedAt.year.toString().padLeft(4, '0')}-${publishedAt.month.toString().padLeft(2, '0')}-${publishedAt.day.toString().padLeft(2, '0')}",
        "created_at": createdAt.toIso8601String(),
      };
}

class Member {
  int id;
  String memberId;
  String firstname;
  String lastname;
  String email;
  String status;
  bool isApproved;
  DateTime approvalDate;
  DateTime expiryDate;
  int daysUntilExpiry;
  bool isExpired;
  bool isExpiringSoon;

  Member({
    required this.id,
    required this.memberId,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.status,
    required this.isApproved,
    required this.approvalDate,
    required this.expiryDate,
    required this.daysUntilExpiry,
    required this.isExpired,
    required this.isExpiringSoon,
  });

  factory Member.fromJson(Map<String, dynamic> json) => Member(
        id: json["id"],
        memberId: json["member_id"],
        firstname: json["firstname"],
        lastname: json["lastname"],
        email: json["email"],
        status: json["status"],
        isApproved: json["is_approved"],
        approvalDate: DateTime.parse(json["approval_date"]),
        expiryDate: DateTime.parse(json["expiry_date"]),
        daysUntilExpiry: json["days_until_expiry"],
        isExpired: json["is_expired"],
        isExpiringSoon: json["is_expiring_soon"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "member_id": memberId,
        "firstname": firstname,
        "lastname": lastname,
        "email": email,
        "status": status,
        "is_approved": isApproved,
        "approval_date": approvalDate.toIso8601String(),
        "expiry_date":
            "${expiryDate.year.toString().padLeft(4, '0')}-${expiryDate.month.toString().padLeft(2, '0')}-${expiryDate.day.toString().padLeft(2, '0')}",
        "days_until_expiry": daysUntilExpiry,
        "is_expired": isExpired,
        "is_expiring_soon": isExpiringSoon,
      };
}

class Statistics {
  int totalEvents;
  int totalNews;
  int totalBlogs;
  int totalGalleryItems;
  int totalNewsletters;

  Statistics({
    required this.totalEvents,
    required this.totalNews,
    required this.totalBlogs,
    required this.totalGalleryItems,
    required this.totalNewsletters,
  });

  factory Statistics.fromJson(Map<String, dynamic> json) => Statistics(
        totalEvents: json["total_events"],
        totalNews: json["total_news"],
        totalBlogs: json["total_blogs"],
        totalGalleryItems: json["total_gallery_items"],
        totalNewsletters: json["total_newsletters"],
      );

  Map<String, dynamic> toJson() => {
        "total_events": totalEvents,
        "total_news": totalNews,
        "total_blogs": totalBlogs,
        "total_gallery_items": totalGalleryItems,
        "total_newsletters": totalNewsletters,
      };
}
