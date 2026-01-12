import 'package:get/get.dart';

import '../controller/animalEntryController.dart';
import '../provider/animal_entry_provider.dart';

class AnimalEntryBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AnimalEntryProvider>(() => AnimalEntryProvider());

    Get.lazyPut<AnimalEntryController>(
        () => AnimalEntryController(animalEntryProvider: Get.find()));
  }
}
