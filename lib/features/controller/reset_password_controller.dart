import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../../core/common_ui/commonStrings.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/string_constants.dart';
import '../model/response_data_model.dart';
import '../provider/login_auth_provider.dart';
import 'loginScreenController.dart';

class ReSetPasswordController extends GetxController {
  final LoginAuthProvider loginAuthProvider;

  ReSetPasswordController({required this.loginAuthProvider});

  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  final FocusNode confirmpasswordNode = FocusNode();
  final FocusNode newPasswordNode = FocusNode();

  RxBool newPasswordErrorBool = false.obs;
  RxBool confirmPasswordErrorBool = false.obs;

  RxBool newPasswordObsecuredBool = false.obs;
  RxBool confirmPasswordObsecuredBool = false.obs;
  RxBool showLoader = false.obs;

  var data = Get.arguments;
  RxString otp = "".obs;
  RxString identifier = "".obs;

  @override
  void onInit() {
    if (data != null) {
      otp.value = data["otp"];
      identifier.value = data["identifier"];
    }
    super.onInit();
  }

  changePassword() {
    if (newPasswordController.text.isEmpty &&
        confirmPasswordController.text.isEmpty) {
      newPasswordErrorBool.value = true;
      confirmPasswordErrorBool.value = true;
    } else if (newPasswordController.length < 8 ||
        validateStructure(newPasswordController.text) == false) {
      newPasswordErrorBool.value = true;
    } else if (confirmPasswordController.length < 8) {
      confirmPasswordErrorBool.value = true;
    } else if (confirmPasswordController.text.toString() !=
        newPasswordController.text.toString()) {
      confirmPasswordErrorBool.value = true;
    } else {
      showLoader.value = true;
      var map = {
        "identifier": identifier.value,
        "password": confirmPasswordController.text,
        "otp": otp.value
      };

      loginAuthProvider
          .resetPassword(
              body: map,
              onPressErrorOkButton: (Response response) {
                var resetPasswordResponse =
                    ResponseDataModel.fromJson(response.body);
                print("response?.code : ${resetPasswordResponse.message}");
                var isValidOtp = resetPasswordResponse.status ?? true;
                //resetPasswordResponse?.data?.isOtpValid ?? true;
                var message = resetPasswordResponse.message ?? "";
                if (!isValidOtp &&
                    message.toString().toLowerCase().contains("otp")) {
                  Get.back();
                }
              })
          .catchError((onError) {
        showLoader.value = false;
      }).then((response) async {
        if (response?.code == 200) {
          showLoader.value = false;

          if (Get.isRegistered<LoginScreenController>()) {
            Get.until((route) {
              if (route.settings.name == Routes.login) {
                //Return to the specified page
                return true;
              } else {
                return false;
              }
            });
          }

          showCommonAlertSingleButtonDialog(
              context: Get.context!,
              title: StringConstants.strSuccess.tr,
              subHeader: response?.message ?? "",
              okPressed: () {
                Get.back();
              });
        } else {
          showLoader.value = false;
        }
      }).catchError((onError) {
        showLoader.value = false;
      });
    }
  }
}
