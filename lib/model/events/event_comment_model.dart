class EventComment {
  final int id;
  final String eventId;
  final String name;
  final String email;
  final String? message;
  final String? date;
  final DateTime createdAt;
  final DateTime updatedAt;

  EventComment({
    required this.id,
    required this.eventId,
    required this.name,
    required this.email,
    this.message,
    this.date,
    required this.createdAt,
    required this.updatedAt,
  });

  factory EventComment.fromJson(Map<String, dynamic> json) {
    return EventComment(
      id: json['id'],
      eventId: json['event_id'],
      name: json['name'],
      email: json['email'],
      message: json['message'],
      date: json['date'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'event_id': eventId,
      'name': name,
      'email': email,
      'message': message,
      'date': date,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
