
class ServicesModel {
  bool? success;
  List<ServiceModel>? data;
  PaginationModel? pagination;

  ServicesModel({
    this.success,
    this.data,
    this.pagination,
  });

  ServicesModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];

    if (json['data'] != null) {
      data = <ServiceModel>[];
      json['data'].forEach((v) {
        data!.add(ServiceModel.fromJson(v));
      });
    }

    pagination = json['pagination'] != null
        ? PaginationModel.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};

    json['success'] = success;

    if (data != null) {
      json['data'] = data!.map((v) => v.toJson()).toList();
    }

    if (pagination != null) {
      json['pagination'] = pagination!.toJson();
    }

    return json;
  }
}

class ServiceModel {
  String? id;
  String? name;
  String? category;
  String? description;
  num? price;
  int? durationMinutes;
  num? rating;
  int? reviewsCount;
  String? image;
  List<String>? gallery;
  bool? isFeatured;
  bool? isAvailable;
  String? city;
  int? version;
  String? createdAt;
  String? updatedAt;

  ServiceModel({
    this.id,
    this.name,
    this.category,
    this.description,
    this.price,
    this.durationMinutes,
    this.rating,
    this.reviewsCount,
    this.image,
    this.gallery,
    this.isFeatured,
    this.isAvailable,
    this.city,
    this.version,
    this.createdAt,
    this.updatedAt,
  });

  ServiceModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    category = json['category'];
    description = json['description'];
    price = json['price'];
    durationMinutes = json['durationMinutes'];
    rating = json['rating'];
    reviewsCount = json['reviewsCount'];
    image = json['image'];

    if (json['gallery'] != null) {
      gallery = List<String>.from(json['gallery']);
    }

    isFeatured = json['isFeatured'];
    isAvailable = json['isAvailable'];
    city = json['city'];
    version = json['__v'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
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
      'gallery': gallery,
      'isFeatured': isFeatured,
      'isAvailable': isAvailable,
      'city': city,
      '__v': version,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class PaginationModel {
  int? page;
  int? limit;
  int? total;
  int? pages;

  PaginationModel({
    this.page,
    this.limit,
    this.total,
    this.pages,
  });

  PaginationModel.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    pages = json['pages'];
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'limit': limit,
      'total': total,
      'pages': pages,
    };
  }
}
