import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wildlife_welfare/core/utils/string_extensions.dart';

import '../provider/login_auth_provider.dart';

class CodeVerificationController extends GetxController {
  final LoginAuthProvider loginAuthProvider;

  CodeVerificationController({required this.loginAuthProvider});

  RxString otp = "".obs;
  RxString identifier = "".obs;
  var isCounterStop = false.obs;
  var start = 0.obs;
  Timer? timer;
  var data = Get.arguments;
  final pinController = TextEditingController();
  FocusNode otpFocusNode = FocusNode();
  RxBool showLoader = false.obs;

  @override
  void onInit() {
    if (data != null) {
      otp.value = data["otp"].toString().toStringConversion() ?? "";
      identifier.value =
          data["identifier"].toString().toStringConversion() ?? "";
    }
    startTimer();
    super.onInit();
  }

  void startTimer() {
    isCounterStop.value = false;
    start.value = 60;
    const oneSec = const Duration(seconds: 1);
    timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (start == 0) {
          timer.cancel();
          isCounterStop.value = true;
        } else {
          start--;
        }
      },
    );
  }

  String formatTime(int seconds) {
    return '${(Duration(seconds: seconds))}'.split('.')[0].padLeft(8, '0');
  }

  resendOtpApi() async {
    showLoader.value = true;
    var map = {'identifier': identifier.value};
    await loginAuthProvider.forgotPasswordOtp(body: map).catchError((onError) {
      showLoader.value = false;
    }).then((response) async {
      if (response?.code == 200) {
        showLoader.value = false;
        startTimer();
        print("response success ${response?.toJson()}");
      } else {
        showLoader.value = false;
      }
    });
  }

  verifyEmailOrMobileNo() async {
    showLoader.value = true;
    var map = {'identifier': identifier.value, "otp": pinController.text};
    await loginAuthProvider
        .verifyEmailOrMobileNo(body: map)
        .catchError((onError) {
      showLoader.value = false;
    }).then((response) async {
      if (response?.code == 200) {
        showLoader.value = false;
        Get.back(result: {"update": "update"});
        print("response success ${response?.toJson()}");
      } else {
        showLoader.value = false;
      }
    });
  }
}
