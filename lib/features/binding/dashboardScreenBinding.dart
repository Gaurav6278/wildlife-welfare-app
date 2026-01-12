

  import 'package:get/get.dart';

import '../controller/dashboardScreenController.dart';
import '../provider/profile_provider.dart';

class DashboardScreenBinding extends Bindings {
  @override
  void dependencies() {
   Get.lazyPut<ProfileProvider>(() => ProfileProvider());
    Get.put<DashboardScreenController>(DashboardScreenController(profileProvider: Get.find()));
  }
}