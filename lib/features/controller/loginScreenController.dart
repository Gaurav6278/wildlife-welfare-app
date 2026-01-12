import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wildlife_welfare/core/common_ui/local_storage.dart';

import '../../core/fixtures/routes.dart';
import '../../core/functionality/commin_login_functionality.dart';
import '../../core/network_utility/controller/network_controller.dart';
import '../provider/login_auth_provider.dart';

class LoginScreenController extends GetxController {
  final LoginAuthProvider loginAuthProvider;

  LoginScreenController({required this.loginAuthProvider});

  RxBool showPasswordError = false.obs;
  RxBool emailError = false.obs;
  RxBool passwordObsecuredBool = false.obs;
  RxBool showLoader = false.obs;

  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  var networkController = Get.put(NetworkController(), permanent: true);

  void loginUser() async {
    FocusManager.instance.primaryFocus?.unfocus();

    if (emailController.text.isEmpty && passwordController.text.isEmpty) {
      emailError.value = true;
      showPasswordError.value = true;
    } else {
      if (emailController.text.isEmpty ||
          !GetUtils.isEmail(emailController.text)) {
        emailError.value = true;
      } else if (passwordController.text.isEmpty) {
        showPasswordError.value = true;
      } else {
        showLoader.value = true;
        await loginAuthProvider
            .loginUser(
                email: emailController.text.trim(),
                password: passwordController.text.trim())
            .catchError((onError) {
          showLoader.value = false;
          print("onError>> ${onError.toString()}");
        }).then((loginResponse) async {
          if (loginResponse?.code == 200) {
            showLoader.value = false;

            await CommonLoginFunctionality().saveToLocalStorage(loginResponse);
            Prefs.write('user_role', loginResponse?.data?.role);
            Get.offAllNamed(Routes.Dashboard);

            print("response success ${loginResponse?.toJson()}");
          } else {
            showLoader.value = false;
          }
        }).catchError((onError) {
          showLoader.value = false;
        });
      }
    }
  }

  goToSignupScreen() {
    var arguments = Get.arguments;
    Get.toNamed(Routes.signup, arguments: arguments);
  }
}
