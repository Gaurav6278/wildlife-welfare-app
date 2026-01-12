import 'package:get/get.dart';

import '../controller/fetch_amimalList_controller.dart';
import '../provider/animal_list_provider.dart';


class AnimalListBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AnimalListProvider>(() => AnimalListProvider());

    Get.lazyPut<FetchAnimalListController>(
        () => FetchAnimalListController(animalListingProvider: Get.find()));
  }
}
