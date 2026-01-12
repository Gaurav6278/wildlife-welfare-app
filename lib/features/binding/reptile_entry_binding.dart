import 'package:get/get.dart';

import '../controller/reptileEntryController.dart';
import '../provider/reptile_entry_provider.dart';

class ReptileEntryBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReptileEntryProvider>(() => ReptileEntryProvider());

    Get.lazyPut<ReptileEntryController>(
        () => ReptileEntryController(reptileEntryProvider: Get.find()));
  }
}
