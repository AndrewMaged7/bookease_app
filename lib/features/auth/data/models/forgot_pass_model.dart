class ForgotPassModel {
  bool? success;
  String? message;
  String? otp;

  ForgotPassModel({this.success, this.message, this.otp});

  ForgotPassModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    otp = json['otp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['success'] = success;
    data['message'] = message;
    data['otp'] = otp;
    return data;
  }
}
