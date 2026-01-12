import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../core/network_utility/controller/network_controller.dart';
import '../model/notification_list_response_model.dart';
import '../provider/notification_list_provider.dart';

class NotificationController extends GetxController {
  NotificationListProvider notificationListProvider;
  RxInt start = 0.obs;

  NotificationController({required this.notificationListProvider});

  var networkController = Get.put(NetworkController());
  ScrollController listController = ScrollController();

  RxBool showLoader = true.obs;
  RxBool loadMore = false.obs;
  final int length = 15;
  RxInt totalNumberOfRecord = 0.obs;
  var notificationList = <NotificationList>[].obs;

  @override
  void onInit() {
    listController.addListener(pagination);
    getNotificationLstResponse();
    super.onInit();
  }

  void pagination() {
    if ((listController.position.pixels ==
        listController.position.maxScrollExtent)) {
      if (totalNumberOfRecord.value > start.value) {
        loadMore.value = true;
        start.value += length;
        print("start.value<<<<${start.value}");
        getNotificationLstResponse();
      }
    }
  }

  void onRefresh() async {
    getNotificationLstResponse(isFromRefresh: true);
  }

  Future<void> getNotificationLstResponse({bool isFromRefresh = false}) async {
    if (isFromRefresh) {
      notificationList.clear();

      loadMore.value = false;
      loadMore.refresh();
    }

    if (loadMore.value == false) {
      showLoader.value = true;
      showLoader.refresh();
    }

    NotificationListResponse? notificationListResponse =
        await notificationListProvider
            .getNotificationList()
            .catchError((onError) {
      showLoader(false);
      loadMore(false);
    });

    if (notificationListResponse != null &&
        notificationListResponse.data != null) {
      if (isFromRefresh) {
        notificationList.clear();
      }
      notificationList.addAll(notificationListResponse.data ?? []);
      showLoader.value = false;
      loadMore.value = false;
      showLoader.refresh();
      loadMore.refresh();
      notificationList.refresh();
    } else {
      showLoader.value = false;
      loadMore.value = false;
      loadMore.refresh();
      showLoader.refresh();
      notificationList.refresh();
    }
  }
}
