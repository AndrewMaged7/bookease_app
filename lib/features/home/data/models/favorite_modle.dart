class FavoritesModel {
  bool? success;
  List<Data>? data;

  FavoritesModel({this.success, this.data});

  FavoritesModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    final list = json['data'];
    // الـ GET بيرجع List، لكن الـ POST بيرجع عنصر واحد فبنتجاهله
    if (list is List) {
      data = list.map((v) => Data.fromJson(v)).toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? sId;
  String? serviceId;
  String? name;
  String? category;
  String? description;
  int? price;
  int? durationMinutes;
  double? rating;
  int? reviewsCount;
  String? image;
  String? city;

  Data({
    this.sId,
    this.serviceId,
    this.name,
    this.category,
    this.description,
    this.price,
    this.durationMinutes,
    this.rating,
    this.reviewsCount,
    this.image,
    this.city,
  });

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];

    final service = json['service'];
    // لو service راجعة object، تفاصيل الخدمة بتبقى جواها
    final Map<String, dynamic> details =
        service is Map<String, dynamic> ? service : json;

    serviceId = service is String ? service : details['_id'];

    name = details['name'];
    category = details['category'];
    description = details['description'];
    price = (details['price'] as num?)?.toInt();
    durationMinutes = (details['durationMinutes'] as num?)?.toInt();
    rating = (details['rating'] as num?)?.toDouble();
    reviewsCount = (details['reviewsCount'] as num?)?.toInt();
    image = details['image'];
    city = details['city'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['service'] = serviceId;
    data['name'] = name;
    data['category'] = category;
    data['description'] = description;
    data['price'] = price;
    data['durationMinutes'] = durationMinutes;
    data['rating'] = rating;
    data['reviewsCount'] = reviewsCount;
    data['image'] = image;
    data['city'] = city;
    return data;
  }
}