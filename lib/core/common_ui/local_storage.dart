import 'dart:convert';

import 'package:get_storage/get_storage.dart';

class Prefs {
  static const String UserId = "UserId";
  static const String Name = "Name";
  static const String UserEmail = "UserEmail";
  static const String UserPhone = "UserPhone";
  static const String DOB = "DOB";
  static const String Address = "Address";
  static const String City = "City";
  static const String State = "State";
  static const String Qualification = "Qualification";
  static const String Gender = "Gender";
  static const String ProfilePhoto = "ProfilePhoto";
  static const String AadharPhotoFront = "AadharPhotoFront";
  static const String AadharPhotoBack = "AadharPhotoBack";
  static const String TOKEN = "token";

  static const String isVerified = "isVerified";
  static const String UserRole = "user_role";

  static const String USER_DATA = "user_data";
  static const String loginType = "login_type";
  static const String selectedLang = "languageType";

  static read(String key) {
    var box = GetStorage();
    return box.read(key);
  }

  static write(String key, value) {
    var box = GetStorage();
    box.write(key, value);
  }

  static readObj(String key) {
    var box = GetStorage();
    var data = box.read(key);
    return data != null ? json.decode(data) : null;
  }

  static writeObj(String key, value) {
    var box = GetStorage();
    box.write(key, json.encode(value));
  }

  static erase() {
    var box = GetStorage();
    box.erase();
  }
}
