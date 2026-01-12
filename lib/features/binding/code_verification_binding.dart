
import 'package:get/get.dart';

import '../controller/code_verification_controller.dart';
import '../provider/login_auth_provider.dart';

class CodeVerificationBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginAuthProvider>(() => LoginAuthProvider());
    Get.lazyPut<CodeVerificationController>(
            () => CodeVerificationController(loginAuthProvider: Get.find()));
  }
}
