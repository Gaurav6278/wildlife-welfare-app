

import 'package:wildlife_welfare/core/utils/string_extensions.dart';

class LoginResponseModel {
  int? status;
  String? message;
  int? code;
  ProfileData? data;

  LoginResponseModel({this.status, this.message, this.code, this.data});

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'].toString().toIntConversion();
    message = json['message'].toString().toStringConversion();
    code = json['code'].toString().toIntConversion();
    data = json['data'] != null ? ProfileData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    data['code'] = code;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class ProfileData {
  String? id;
  String? name;
  String? email;
  String? emailVerifiedAt;
  String? createdAt;
  String? updatedAt;
  String? role;
  String? phone;
  String? dob;
  String? address;
  String? city;
  String? state;
  String? qualification;
  String? gender;
  String? profilePhoto;
  String? aadharPhotoFront;
  String? aadharPhotoBack;
  int? verified;
  String? token;

  ProfileData(
      {this.id,
        this.name,
        this.email,
        this.emailVerifiedAt,
        this.createdAt,
        this.updatedAt,
        this.role,
        this.phone,
        this.dob,
        this.address,
        this.city,
        this.state,
        this.qualification,
        this.gender,
        this.profilePhoto,
        this.aadharPhotoFront,
        this.aadharPhotoBack,
        this.verified,
      this.token});

  ProfileData.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString().toStringConversion();
    name = json['name'].toString().toStringConversion();
    email = json['email'].toString().toStringConversion();
    emailVerifiedAt = json['email_verified_at'].toString().toStringConversion();
    createdAt = json['created_at'].toString().toStringConversion();
    updatedAt = json['updated_at'].toString().toStringConversion();
    role = json['role'].toString().toStringConversion();
    phone = json['phone'].toString().toStringConversion();
    dob = json['dob'].toString().toStringConversion();
    city = json['city'].toString().toStringConversion();
    address = json['address'].toString().toStringConversion();
    state = json['state'].toString().toStringConversion();
    qualification = json['qualification'].toString().toStringConversion();
    gender = json['gender'].toString().toStringConversion();
    profilePhoto = json['profile_photo'].toString().toStringConversion();
    aadharPhotoFront = json['aadhar_photo_front'].toString().toStringConversion();
    aadharPhotoBack = json['aadhar_photo_back'].toString().toStringConversion();
    verified = json['verified'];
    token = json['token'].toString().toStringConversion();
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['email_verified_at'] = emailVerifiedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['role'] = role;
    data['phone'] = phone;
    data['dob'] = dob;
    data['address'] = address;
    data['city'] = city;
    data['state'] = state;
    data['qualification'] = qualification;
    data['gender'] = gender;
    data['profile_photo'] = profilePhoto;
    data['aadhar_photo_front'] = aadharPhotoFront;
    data['aadhar_photo_back'] = aadharPhotoBack;
    data['verified'] = verified;
    data['token'] = token;

    return data;
  }
}


