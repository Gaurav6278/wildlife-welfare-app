import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/fixtures/routes.dart';
import '../provider/login_auth_provider.dart';

class ForgetPasswordController extends GetxController {
  final LoginAuthProvider loginAuthProvider;

  ForgetPasswordController({required this.loginAuthProvider});

  TextEditingController numberTextController = TextEditingController();
  RxBool phoneNumberError = false.obs;
  RxString identifier = "".obs;
  FocusNode numberNode = FocusNode();

  TextEditingController emailController = TextEditingController();
  RxBool showLoader = false.obs;
  RxBool emailError = false.obs;

  forgetPasswordEmailOtp() async {
    if (emailController.text.isEmpty ||
        !GetUtils.isEmail(emailController.text)) {
      emailError.value = true;
      print("error is show");
    } else {
      Get.back();
      identifier.value = emailController.text;
      showLoader.value = true;
      var map = {'identifier': emailController.text};
      await loginAuthProvider
          .forgotPasswordOtp(body: map)
          .catchError((onError) {
        showLoader.value = false;
      }).then((response) async {
        if (response?.code == 200) {
          showLoader.value = false;
          print("response success ${response?.toJson()}");
          Get.toNamed(Routes.CodeVerificationScreen, arguments: {
            "identifier": emailController.text.toString(),
            "OTP": response?.otp
          });
        } else {
          showLoader.value = false;
        }
      });
    }
  }

  forgetPasswordPhoneNoOtp() async {
    if (numberTextController.text.isEmpty ||
        !GetUtils.isPhoneNumber(numberTextController.text)) {
      phoneNumberError.value = true;
      print("error is show");
    } else {
      Get.back();
      identifier.value = numberTextController.text;
      showLoader.value = true;
      var map = {'identifier': numberTextController.text};
      await loginAuthProvider
          .forgotPasswordOtp(body: map)
          .catchError((onError) {
        showLoader.value = false;
      }).then((response) async {
        if (response?.code == 200) {
          showLoader.value = false;
          print("response success ${response?.toJson()}");
          Get.toNamed(Routes.CodeVerificationScreen, arguments: {
            "identifier": numberTextController.text.toString(),
            "OTP": response?.otp
          });
        } else {
          showLoader.value = false;
        }
      });
    }
  }
}
