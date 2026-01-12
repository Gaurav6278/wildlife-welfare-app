

import 'dart:convert';

import 'package:wildlife_welfare/core/utils/string_extensions.dart';



ResponseDataModel resendOtpResponseFromJson(String str) => ResponseDataModel.fromJson(json.decode(str));

String resendOtpResponseToJson(ResponseDataModel data) => json.encode(data.toJson());

class ResponseDataModel {
  ResponseDataModel({
    this.status,
    this.message,
    this.code,
  //  this.data,
  });

  bool? status;
  String? message;
  int? code;
 // Data? data;

  factory ResponseDataModel.fromJson(Map<String, dynamic> json) => ResponseDataModel(
    status: json["status"],
    message: json["message"].toString().toStringConversion(),
    code: json["code"].toString().toIntConversion(),
   // data: (json["data"] != null && json["data"] != "") ? Data.fromJson(json["data"]) : Data(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "code": code,
  //  "data": data?.toJson(),
  };
}

class Data {
  Data({
    this.otpEmail,
    this.otpPhone
  });

  int? otpEmail;
  int? otpPhone;

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    otpEmail: json["otp_email"].toString().toIntConversion(),
    otpPhone: json["otp_phone"].toString().toIntConversion(),
  );

  Map<String, dynamic> toJson() => {
    "otp_email": otpEmail,
    "otp_phone": otpPhone,
  };
}