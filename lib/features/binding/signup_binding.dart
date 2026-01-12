import 'package:get/get.dart';

import '../controller/signupScreenController.dart';
import '../provider/signup_auth_provider.dart';

class SignUpBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignUpProvider>(() => SignUpProvider());

    Get.lazyPut<SignupScreenController>(
        () => SignupScreenController(signUpProvider: Get.find()));
  }
}
