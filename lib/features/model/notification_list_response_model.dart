import 'package:wildlife_welfare/core/utils/string_extensions.dart';

class NotificationListResponse {
  int? status;
  String? message;
  int? code;
  List<NotificationList>? data;

  NotificationListResponse({this.status, this.message, this.code, this.data});

  NotificationListResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'].toString().toIntConversion();
    message = json['message'].toString().toStringConversion();
    code = json['code'].toString().toIntConversion();
    if (json['data'] != null) {
      data = <NotificationList>[];
      json['data'].forEach((v) {
        data!.add(new NotificationList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['code'] = this.code;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NotificationList {
  int? notificationId;
  int? userId;
  int? role;
  String? notificationTitle;
  String? notificationMessage;
  String? type;
  String? createdAt;
  String? updatedAt;

  NotificationList(
      {this.notificationId,
      this.userId,
      this.role,
      this.notificationTitle,
      this.type,
      this.notificationMessage,
      this.createdAt,
      this.updatedAt});

  NotificationList.fromJson(Map<String, dynamic> json) {
    notificationId = json['id'].toString().toIntConversion();
    userId = json['user_id'].toString().toIntConversion();
    role = json['role'].toString().toIntConversion();
    notificationTitle = json['title'].toString().toStringConversion();
    notificationMessage = json['message'].toString().toStringConversion();
    type = json['to'].toString().toStringConversion();
    createdAt = json['created_at'].toString().toStringConversion();
    updatedAt = json['updated_at'].toString().toStringConversion();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.notificationId;
    data['user_id'] = this.userId;
    data['role'] = this.role;
    data['title'] = this.notificationTitle;
    data['message'] = this.notificationMessage;
    data['to'] = this.type;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;

    return data;
  }
}
