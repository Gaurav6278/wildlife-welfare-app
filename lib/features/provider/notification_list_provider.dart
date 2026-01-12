import 'dart:developer';

import 'package:wildlife_welfare/core/utils/app_end_points.dart';

import '../../core/network_utility/api_hitter.dart';
import '../model/notification_list_response_model.dart';

class NotificationListProvider {
  Future<NotificationListResponse?> getNotificationList() async {
    try {
      var response =
          await ApiHitter.shared.getApi(endPoint: EndPoints.GET_NOTIFICATION);
      return NotificationListResponse.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }
}
