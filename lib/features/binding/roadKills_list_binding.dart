import 'package:get/get.dart';

import '../controller/fetch_roadKillsList_controller.dart';
import '../provider/roadKills_list_provider.dart';

class RoadKillsListBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoadKillsListProvider>(() => RoadKillsListProvider());

    Get.lazyPut<FetchRoadKillsListController>(
        () => FetchRoadKillsListController(roadKillsListProvider: Get.find()));
  }
}
