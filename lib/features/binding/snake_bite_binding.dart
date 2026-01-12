import 'package:get/get.dart';

 import '../controller/snakeBiteController.dart';
 import '../provider/snake_bite_provider.dart';

class SnakeBiteBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SnakeBiteProvider>(() => SnakeBiteProvider());

    Get.lazyPut<SnakeBiteController>(
        () => SnakeBiteController(snakeBiteProvider: Get.find()));
  }
}
