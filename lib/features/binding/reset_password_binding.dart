
import 'package:get/get.dart';

import '../controller/reset_password_controller.dart';
import '../provider/login_auth_provider.dart';


class ResetPasswordBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginAuthProvider>(() => LoginAuthProvider());
    Get.lazyPut<ReSetPasswordController>(
            () => ReSetPasswordController(loginAuthProvider: Get.find()));
  }
}
