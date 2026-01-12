import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/common_ui/commonStrings.dart';
import '../../core/fixtures/routes.dart';
import '../../core/functionality/commin_login_functionality.dart';
import '../../core/utils/string_constants.dart';
import '../model/request/registration_form_data_model.dart';
import '../provider/login_auth_provider.dart';

class OtpVerificationController extends GetxController {
  final LoginAuthProvider loginAuthProvider;

  OtpVerificationController({required this.loginAuthProvider});

  late TextEditingController otpEmailController = TextEditingController();
  FocusNode otpEmailFocusNode = FocusNode();

  late TextEditingController otpPhoneController = TextEditingController();
  FocusNode otpPhoneFocusNode = FocusNode();

  var isCounterStop = false.obs;

  Timer? timer;

  var start = 0.obs;
  RxBool showLoader = false.obs;
  var registerFormDataModel = RegistrationFormDataModel().obs;
  String? password;

  RxInt otpEmail = 0.obs;
  RxInt otpPhone = 0.obs;
  Map<String, dynamic>? arguments = Get.arguments;

  @override
  void onInit() {
    super.onInit();
    getArguments();
    startTimer();
  }

  @override
  void onClose() {
    timer?.cancel();
    super.dispose();
  }

  getArguments() {
    if (arguments != null) {
      // otpEmailController.text = arguments?[GetArgumentConstants.otpEmail] ?? "";
      //  otpPhoneController.text = arguments?[GetArgumentConstants.otpPhone] ?? "";
      registerFormDataModel.value =
          arguments?[GetArgumentConstants.registrationFormData] ??
              RegistrationFormDataModel();
    }
  }

  void startTimer() {
    isCounterStop.value = false;
    start.value = 60;
    const oneSec = Duration(seconds: 1);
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

  resendOtpApi(String email, String phone) async {
    showLoader.value = true;

    var map = {"email": email,
  //    "phone": phone
    };

    await loginAuthProvider.resendOtp(body: map).catchError((onError) {
      showLoader.value = false;
      print("onError>> ${onError.toString()}");
    }).then((response) async {
      if (response?.code == 200) {
        showLoader.value = false;
        startTimer();
      } else {
        showLoader.value = false;
      }
    }).catchError((onError) {
      showLoader.value = false;
    });
  }

  otpVerification() async {
    showLoader.value = true;

    registerFormDataModel.value.email_otp = otpEmailController.text;
    // registerFormDataModel.value.phone_otp = otpPhoneController.text;

    var map = {
      'name': registerFormDataModel.value.name,
      'email': registerFormDataModel.value.email,
      'password': registerFormDataModel.value.password,
      'password_confirmation': registerFormDataModel.value.password,
      'phone': registerFormDataModel.value.phone,
      'dob': registerFormDataModel.value.dob,
      'address': registerFormDataModel.value.address,
      'city': registerFormDataModel.value.city,
      'state': registerFormDataModel.value.state,
      'qualification': registerFormDataModel.value.qualification,
      'gender': registerFormDataModel.value.gender,
      'otp_email': registerFormDataModel.value.email_otp,
      //  'otp_phone': registerFormDataModel.value.phone_otp,
    };

    Map<String, File?> file = {
      'profile_photo': registerFormDataModel.value.profile_photo,
      'aadhar_photo_front': registerFormDataModel.value.aadhar_photo_front,
      'aadhar_photo_back': registerFormDataModel.value.aadhar_photo_back,
    };
    await loginAuthProvider
        .sendRegisterOTP(body: map, files: file)
        .catchError((onError) {
      showLoader.value = false;
      print("onError>> ${onError.toString()}");
    }).then((response) {
      if (response?.code == 200) {
        showLoader.value = false;
        loginApi();
      } else {
        showLoader.value = false;
      }
    });
  }

  loginApi() async {
    showLoader.value = true;

    await loginAuthProvider
        .loginUser(
            email: registerFormDataModel.value.email,
            password: registerFormDataModel.value.password)
        .catchError((onError) {
      showLoader.value = false;
    }).then((loginResponse) async {
      if (loginResponse?.code == 200) {
        showLoader.value = false;

        await CommonLoginFunctionality().saveToLocalStorage(loginResponse);
        Get.offAllNamed(
          Routes.Dashboard,
        );
      } else {
        showLoader.value = false;
      }
    }).catchError((onError) {
      showLoader.value = false;
      errorAlertBox(
          response: onError.toString(),
          onPressed: () {
            Get.back();
          });
    });
  }
}
