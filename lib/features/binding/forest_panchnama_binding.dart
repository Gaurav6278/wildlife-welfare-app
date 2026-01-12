import 'package:get/get.dart';

import '../controller/forestPanchnamaController.dart';
import '../provider/forest_panchnama_provider.dart';


class ForestPanchnamaBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForestPanchnamaProvider>(() => ForestPanchnamaProvider());

    Get.lazyPut<ForestPanchnamaController>(
        () => ForestPanchnamaController(forestPanchnamaProvider: Get.find()));
  }
}
