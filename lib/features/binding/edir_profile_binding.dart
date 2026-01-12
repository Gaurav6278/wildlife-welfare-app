

import 'package:get/get.dart';

import '../controller/edit_profile_screen_controller.dart';
import '../provider/profile_provider.dart';

class EditProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileProvider>(() => ProfileProvider());
    Get.put<EditProfileScreenController>(EditProfileScreenController(profileProvider: Get.find()));
  }
}