class AvailabilitiesModel {
  bool? success;
  Data? data;

  AvailabilitiesModel({this.success, this.data});

  AvailabilitiesModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? date;
  String? specialistId;
  List<Slots>? slots;

  Data({this.date, this.specialistId, this.slots});

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    specialistId = json['specialistId'];
    if (json['slots'] != null) {
      slots = <Slots>[];
      json['slots'].forEach((v) {
        slots!.add(Slots.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['date'] = date;
    data['specialistId'] = specialistId;
    if (slots != null) {
      data['slots'] = slots!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Slots {
  String? time;
  String? label;
  bool? isBooked;
  bool? isPast;
  bool? isAvailable;

  Slots({this.time, this.label, this.isBooked, this.isPast, this.isAvailable});

  Slots.fromJson(Map<String, dynamic> json) {
    time = json['time'];
    label = json['label'];
    isBooked = json['isBooked'];
    isPast = json['isPast'];
    isAvailable = json['isAvailable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['time'] = time;
    data['label'] = label;
    data['isBooked'] = isBooked;
    data['isPast'] = isPast;
    data['isAvailable'] = isAvailable;
    return data;
  }
}
