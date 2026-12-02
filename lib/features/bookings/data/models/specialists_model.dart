class SpecialistsModel {
  bool? success;
  List<Data>? data;

  SpecialistsModel({this.success, this.data});

  SpecialistsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? sId;
  String? fullName;
  String? title;
  String? bio;
  List<ServiceIds>? serviceIds;
  double? rating;
  int? reviewsCount;
  int? experienceYears;
  String? location;
  String? avatar;
  bool? isAvailable;
  int? iV;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.sId,
      this.fullName,
      this.title,
      this.bio,
      this.serviceIds,
      this.rating,
      this.reviewsCount,
      this.experienceYears,
      this.location,
      this.avatar,
      this.isAvailable,
      this.iV,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    title = json['title'];
    bio = json['bio'];
    if (json['serviceIds'] != null) {
      serviceIds = <ServiceIds>[];
      json['serviceIds'].forEach((v) {
        serviceIds!.add(ServiceIds.fromJson(v));
      });
    }
    rating = json['rating'];
    reviewsCount = json['reviewsCount'];
    experienceYears = json['experienceYears'];
    location = json['location'];
    avatar = json['avatar'];
    isAvailable = json['isAvailable'];
    iV = json['__v'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['title'] = title;
    data['bio'] = bio;
    if (serviceIds != null) {
      data['serviceIds'] = serviceIds!.map((v) => v.toJson()).toList();
    }
    data['rating'] = rating;
    data['reviewsCount'] = reviewsCount;
    data['experienceYears'] = experienceYears;
    data['location'] = location;
    data['avatar'] = avatar;
    data['isAvailable'] = isAvailable;
    data['__v'] = iV;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class ServiceIds {
  String? sId;
  String? name;
  String? category;
  int? price;

  ServiceIds({this.sId, this.name, this.category, this.price});

  ServiceIds.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    category = json['category'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = sId;
    data['name'] = name;
    data['category'] = category;
    data['price'] = price;
    return data;
  }
}
