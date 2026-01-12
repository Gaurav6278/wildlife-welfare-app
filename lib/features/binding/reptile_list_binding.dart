import 'package:get/get.dart';

import '../controller/fetch_reptileList_controller.dart';
import '../provider/reptile_list_provider.dart';

class ReptileListBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReptileListProvider>(() => ReptileListProvider());

    Get.lazyPut<FetchReptileListController>(
        () => FetchReptileListController(reptileListingProvider: Get.find()));
  }
}
