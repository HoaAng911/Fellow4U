/// Model Data đại diện cho một Chuyến đi.
class Trip {
  final String title;
  final String location;
  final String date;
  final String time;
  final String guideName;
  final String imageUrl;
  final String guideImageUrl;
  final String status;
  final double? rating;
  final int? likesCount;
  final String? duration;
  final String? price;
  final int? travelersCount;
  final List<String>? attractions;
  final String? fee;
  final bool isGuideAssigned;

  Trip({
    required this.title,
    required this.location,
    required this.date,
    required this.time,
    required this.guideName,
    required this.imageUrl,
    required this.guideImageUrl,
    this.status = 'Current',
    this.rating,
    this.likesCount,
    this.duration,
    this.price,
    this.travelersCount,
    this.attractions,
    this.fee,
    this.isGuideAssigned = true,
  });

  /// Factory function: Chuyển đổi dữ liệu JSON từ Backend (hoặc Firebase) thành Đối tượng Dart (Dart Object)
  /// Tránh lỗi null (Null-Safety) bằng cách gán giá trị mặc định (e.g. '')
  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      title: json['title'] ?? '',
      location: json['location'] ?? '',
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      guideName: json['guideName'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      guideImageUrl: json['guideImageUrl'] ?? '',
      status: json['status'] ?? 'Current',
      rating: json['rating']?.toDouble(),
      likesCount: json['likesCount'] as int?,
      duration: json['duration'],
      price: json['price'],
      travelersCount: json['travelersCount'] as int?,
      // Ép kiểu List an toàn cho mảng attractions
      attractions: json['attractions'] != null ? List<String>.from(json['attractions']) : null,
      fee: json['fee'],
      isGuideAssigned: json['isGuideAssigned'] ?? true,
    );
  }

  /// Khóa đối tượng Dart thành JSON (Map) để bắn lên Server
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'location': location,
      'date': date,
      'time': time,
      'guideName': guideName,
      'imageUrl': imageUrl,
      'guideImageUrl': guideImageUrl,
      'status': status,
      'rating': rating,
      'likesCount': likesCount,
      'duration': duration,
      'price': price,
      'travelersCount': travelersCount,
      'attractions': attractions,
      'fee': fee,
      'isGuideAssigned': isGuideAssigned,
    };
  }
}
