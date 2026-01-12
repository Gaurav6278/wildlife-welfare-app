import 'package:get/get.dart';

import '../controller/fetch_snakeBite_controller.dart';
import '../provider/snake_bite_list_provider.dart';

class SnakeBiteListBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SnakeBiteListProvider>(() => SnakeBiteListProvider());

    Get.lazyPut<FetchSnakeBiteController>(
        () => FetchSnakeBiteController(snakeBiteListProvider: Get.find()));
  }
}
