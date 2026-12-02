class MyBookingsResponseModel {
  final bool success;
  final List<BookingModel> data;

  const MyBookingsResponseModel({
    required this.success,
    required this.data,
  });

  /// يحوّل الـ Response الكامل: { "success": true, "data": [ ... ] }
  factory MyBookingsResponseModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    return MyBookingsResponseModel(
      success: json['success'] as bool? ?? false,
      data: rawData is List ? BookingModel.fromJsonList(rawData) : const [],
    );
  }

  /// يحوّل List جاية مباشرة من الـ JSON إلى List<BookingModel>
  static List<BookingModel> fromJsonList(List<dynamic> list) {
    return BookingModel.fromJsonList(list);
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.map((booking) => booking.toJson()).toList(),
    };
  }
}

class BookingModel {
  final String id;
  final String bookingCode;
  final String userId;
  final BookingServiceInfo? service;
  final BookingSpecialistInfo? specialist;
  final String date;
  final String time;
  final String status;
  final String paymentMethod;
  final String paymentStatus;
  final num totalAmount;
  final String note;
  final String createdAt;
  final String updatedAt;

  const BookingModel({
    required this.id,
    required this.bookingCode,
    required this.userId,
    this.service,
    this.specialist,
    required this.date,
    required this.time,
    required this.status,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.totalAmount,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final rawService = json['service'];
    final rawSpecialist = json['specialist'];

    return BookingModel(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      bookingCode: json['bookingCode'] as String? ?? '',
      userId: (json['user'] ?? '').toString(),
      service: rawService is Map<String, dynamic>
          ? BookingServiceInfo.fromJson(rawService)
          : (rawService != null
              ? BookingServiceInfo(id: rawService.toString(), name: '', price: 0)
              : null),
      specialist: rawSpecialist is Map<String, dynamic>
          ? BookingSpecialistInfo.fromJson(rawSpecialist)
          : (rawSpecialist != null
              ? BookingSpecialistInfo(id: rawSpecialist.toString(), fullName: '')
              : null),
      date: json['date'] as String? ?? '',
      time: json['time'] as String? ?? '',
      status: json['status'] as String? ?? 'confirmed',
      paymentMethod: json['paymentMethod'] as String? ?? 'cash',
      paymentStatus: json['paymentStatus'] as String? ?? 'pay_on_arrival',
      totalAmount: json['totalAmount'] as num? ?? 0,
      note: (json['note'] ?? json['notes'] ?? '') as String,
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
    );
  }

  /// يحوّل List<dynamic> من الـ JSON إلى List<BookingModel> مباشرة
  static List<BookingModel> fromJsonList(List<dynamic> list) {
    return list
        .whereType<Map<String, dynamic>>()
        .map(BookingModel.fromJson)
        .toList();
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'bookingCode': bookingCode,
      'user': userId,
      if (service != null) 'service': service!.toJson(),
      if (specialist != null) 'specialist': specialist!.toJson(),
      'date': date,
      'time': time,
      'status': status,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'totalAmount': totalAmount,
      'note': note,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class BookingServiceInfo {
  final String id;
  final String name;
  final String category;
  final String description;
  final num price;
  final int durationMinutes;
  final num rating;
  final int reviewsCount;
  final String image;
  final String city;

  const BookingServiceInfo({
    required this.id,
    required this.name,
    this.category = '',
    this.description = '',
    required this.price,
    this.durationMinutes = 0,
    this.rating = 0,
    this.reviewsCount = 0,
    this.image = '',
    this.city = '',
  });

  factory BookingServiceInfo.fromJson(Map<String, dynamic> json) {
    return BookingServiceInfo(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      name: json['name'] as String? ?? '',
      category: json['category'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: json['price'] as num? ?? 0,
      durationMinutes: (json['durationMinutes'] as num?)?.toInt() ?? 0,
      rating: json['rating'] as num? ?? 0,
      reviewsCount: (json['reviewsCount'] as num?)?.toInt() ?? 0,
      image: json['image'] as String? ?? '',
      city: json['city'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'category': category,
      'description': description,
      'price': price,
      'durationMinutes': durationMinutes,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'image': image,
      'city': city,
    };
  }
}

class BookingSpecialistInfo {
  final String id;
  final String fullName;
  final String title;
  final String bio;
  final num rating;
  final int reviewsCount;
  final int experienceYears;
  final String location;
  final String avatar;
  final bool isAvailable;

  const BookingSpecialistInfo({
    required this.id,
    required this.fullName,
    this.title = '',
    this.bio = '',
    this.rating = 0,
    this.reviewsCount = 0,
    this.experienceYears = 0,
    this.location = '',
    this.avatar = '',
    this.isAvailable = true,
  });

  factory BookingSpecialistInfo.fromJson(Map<String, dynamic> json) {
    return BookingSpecialistInfo(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      fullName: json['fullName'] as String? ?? '',
      title: json['title'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      rating: json['rating'] as num? ?? 0,
      reviewsCount: (json['reviewsCount'] as num?)?.toInt() ?? 0,
      experienceYears: (json['experienceYears'] as num?)?.toInt() ?? 0,
      location: json['location'] as String? ?? '',
      avatar: json['avatar'] as String? ?? '',
      isAvailable: json['isAvailable'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fullName': fullName,
      'title': title,
      'bio': bio,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'experienceYears': experienceYears,
      'location': location,
      'avatar': avatar,
      'isAvailable': isAvailable,
    };
  }
}