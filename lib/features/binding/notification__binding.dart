
import 'package:get/get.dart';

import '../controller/notification_controller.dart';
import '../provider/notification_list_provider.dart';

class NotificationScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationListProvider>(() => NotificationListProvider());
    Get.put<NotificationController>(NotificationController(notificationListProvider: Get.find()));
  }
}