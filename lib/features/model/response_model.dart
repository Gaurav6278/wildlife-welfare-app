

class ResponseModel {
  bool? status;
  String? message;
  int? code;
  String? otp;

  ResponseModel({this.status, this.message, this.code, this.otp});

  ResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    code = json['code'];
    otp = json['otp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    data['code'] = code;
    data['otp'] = this.otp;
    return data;
  }
}
