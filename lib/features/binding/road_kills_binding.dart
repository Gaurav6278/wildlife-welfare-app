import 'package:get/get.dart';

import '../controller/roadKillsController.dart';
import '../provider/road_kills_provider.dart';

class RoadKillsBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoadKillsProvider>(() => RoadKillsProvider());

    Get.lazyPut<RoadKillsController>(
        () => RoadKillsController(roadKillsProvider: Get.find()));
  }
}
