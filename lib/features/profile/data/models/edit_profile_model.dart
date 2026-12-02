class ProfileResponseModel {
  final bool success;
  final UserProfileModel? data;

  const ProfileResponseModel({
    required this.success,
    this.data,
  });

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    return ProfileResponseModel(
      success: json['success'] as bool? ?? false,
      data: rawData is Map<String, dynamic>
          ? UserProfileModel.fromJson(rawData)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      if (data != null) 'data': data!.toJson(),
    };
  }
}

class UserProfileModel {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String avatar;
  final String city;
  final String role;

  const UserProfileModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.avatar,
    required this.city,
    required this.role,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      avatar: json['avatar'] as String? ?? '',
      city: json['city'] as String? ?? '',
      role: json['role'] as String? ?? 'customer',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'avatar': avatar,
      'city': city,
      'role': role,
    };
  }

  Map<String, dynamic> toUpdateJson({
    String? fullName,
    String? phone,
    String? city,
    String? avatar,
  }) {
    return {
      if (fullName != null) 'fullName': fullName,
      if (phone != null) 'phone': phone,
      if (city != null) 'city': city,
      if (avatar != null) 'avatar': avatar,
    };
  }

  UserProfileModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    String? avatar,
    String? city,
    String? role,
  }) {
    return UserProfileModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatar: avatar ?? this.avatar,
      city: city ?? this.city,
      role: role ?? this.role,
    );
  }
}

class EditProfileRequestModel {
  final String? fullName;
  final String? phone;
  final String? city;
  final String? avatar;

  const EditProfileRequestModel({
    this.fullName,
    this.phone,
    this.city,
    this.avatar,
  });

  factory EditProfileRequestModel.fromDiff({
    required String currentFullName,
    required String initialFullName,
    required String currentPhone,
    required String initialPhone,
    required String currentCity,
    required String initialCity,
    required String currentAvatar,
    required String initialAvatar,
  }) {
    final trimmedName = currentFullName.trim();
    final trimmedPhone = currentPhone.trim();
    final trimmedCity = currentCity.trim();
    final trimmedAvatar = currentAvatar.trim();

    return EditProfileRequestModel(
      fullName: trimmedName != initialFullName.trim() ? trimmedName : null,
      phone: trimmedPhone != initialPhone.trim() ? trimmedPhone : null,
      city: trimmedCity != initialCity.trim() ? trimmedCity : null,
      avatar: trimmedAvatar != initialAvatar.trim() ? trimmedAvatar : null,
    );
  }

  bool get hasChanges =>
      fullName != null || phone != null || city != null || avatar != null;

  Map<String, dynamic> toJson() {
    return {
      if (fullName != null) 'fullName': fullName,
      if (phone != null) 'phone': phone,
      if (city != null) 'city': city,
      if (avatar != null) 'avatar': avatar,
    };
  }
}

class EditProfileResponseModel {
  final bool success;
  final String message;
  final UserProfileModel? data;

  const EditProfileResponseModel({
    required this.success,
    this.message = '',
    this.data,
  });

  factory EditProfileResponseModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    return EditProfileResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: rawData is Map<String, dynamic>
          ? UserProfileModel.fromJson(rawData)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      if (message.isNotEmpty) 'message': message,
      if (data != null) 'data': data!.toJson(),
    };
  }
}