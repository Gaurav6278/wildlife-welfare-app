  import 'package:get/get.dart';

import '../controller/forgetPasswordController.dart';
import '../provider/login_auth_provider.dart';


class ForgetPasswordBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginAuthProvider>(() => LoginAuthProvider());
    Get.lazyPut<ForgetPasswordController>(
            () => ForgetPasswordController(loginAuthProvider: Get.find()));
  }
}
