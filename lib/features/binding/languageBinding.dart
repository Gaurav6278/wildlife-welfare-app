
import 'package:get/get.dart';

import '../controller/languageController.dart';

class LanguageBinding extends Bindings {
  @override
  void dependencies() {

     Get.put<LanguageController>(LanguageController());
  }
}