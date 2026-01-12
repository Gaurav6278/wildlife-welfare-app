import 'package:get/get.dart';

import '../controller/loginScreenController.dart';
import '../provider/login_auth_provider.dart';


class LoginBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginAuthProvider>(() => LoginAuthProvider());
    Get.lazyPut<LoginScreenController>(
            () => LoginScreenController(loginAuthProvider: Get.find()));
  }
}
