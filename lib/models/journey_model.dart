class Journey {
  final int? id;
  final String title;
  final String location;
  final String date;
  final int likes;
  final List<String> images;
  final int? userId;
  final DateTime? createdAt;

  Journey({
    this.id,
    required this.title,
    required this.location,
    required this.date,
    this.likes = 0,
    required this.images,
    this.userId,
    this.createdAt,
  });

  factory Journey.fromJson(Map<String, dynamic> json) {
    return Journey(
      id: json['id'],
      title: json['title'] ?? '',
      location: json['location'] ?? '',
      date: json['date'] ?? '',
      likes: json['likes'] ?? 0,
      images: List<String>.from(json['images'] ?? []),
      userId: json['userId'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'location': location,
      'date': date,
      'likes': likes,
      'images': images,
      if (userId != null) 'userId': userId,
    };
  }
}
