import 'dart:async';
import 'dart:developer';
import 'package:get/get.dart';
import 'dart:io';

import '../../core/common_ui/local_storage.dart';
import '../../core/network_utility/api_hitter.dart';
import '../../core/utils/app_end_points.dart';
import '../model/login_response_model.dart';
import '../model/response_data_model.dart';
import '../model/response_model.dart';

class LoginAuthProvider {
  Future<LoginResponseModel?> loginUser(
      {required String email, required String password}) async {
    try {
      var response = await ApiHitter.shared.postApi(
          endPoint: EndPoints.LOGIN,
          body: {"email": email, "password": password},
          isShowNoInternetConnectionpPopUp: true);
      return LoginResponseModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  Future<ResponseDataModel?> sendRegisterOTP(
      {required Map<String, dynamic> body, Map<String, File?>? files}) async {
    try {
      var response = await ApiHitter.shared.multipartCommonApi(
          endpoint: EndPoints.VERIFY_OTP, requestFields: body, files: files);
      return ResponseDataModel.fromJson(response);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  Future<ResponseDataModel?> resendOtp({
    required Map<String, dynamic> body,
  }) async {
    try {
      var response = await ApiHitter.shared.postApi(
          endPoint: EndPoints.RESEND_OTP,
          body: body,
          isShowNoInternetConnectionpPopUp: true);
      return ResponseDataModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  Future<ResponseModel?> forgotPasswordOtp({
    required Map<String, dynamic> body,
  }) async {
    try {
      String? user_id = await Prefs.read(Prefs.UserId);

      var response = await ApiHitter.shared.postApi(
          endPoint: (user_id != null && user_id.isNotEmpty)
              ? "${EndPoints.UPDATE_EMAIL_MOBILE}$user_id"
              : EndPoints.FORGOT_PASSWARD_OTP,
          body: body,
          isShowNoInternetConnectionpPopUp: true);
      return ResponseModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  Future<ResponseDataModel?> resetPassword(
      {required Map<String, dynamic> body,
      Function(Response response)? onPressErrorOkButton}) async {
    try {
      var response = await ApiHitter.shared.postApi(
          endPoint: EndPoints.RESET_PASSWORD,
          body: body,
          isShowNoInternetConnectionpPopUp: true,
          onPressErrorOkButton: onPressErrorOkButton);
      return ResponseDataModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  Future<ResponseDataModel?> verifyEmailOrMobileNo(
      {required Map<String, dynamic> body,
      Function(Response response)? onPressErrorOkButton}) async {
    try {
      String user_id = await Prefs.read(Prefs.UserId);

      var response = await ApiHitter.shared.postApi(
          endPoint: "${EndPoints.VERIFY_EMAIL_MOBILE_OTP}$user_id",
          body: body,
          isShowNoInternetConnectionpPopUp: true,
          onPressErrorOkButton: onPressErrorOkButton);
      return ResponseDataModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }
}
