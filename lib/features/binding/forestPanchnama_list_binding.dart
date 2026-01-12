import 'package:get/get.dart';

import '../controller/fetch_forestPanchnama_controller.dart';
import '../provider/forest_panchnama_list_provider.dart';

class ForestPanchnamaListBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FetchForestPanchnamaProvider>(() => FetchForestPanchnamaProvider());

    Get.lazyPut<FetchForestPanchnamaController>(
        () => FetchForestPanchnamaController(forestPanchnamaProvider: Get.find()));
  }
}
