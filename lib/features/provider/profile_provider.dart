import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:get/get.dart';

import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/local_storage.dart';
import '../../core/network_utility/api_hitter.dart';
import '../../core/utils/app_end_points.dart';
import '../../core/utils/string_constants.dart';
import '../model/login_response_model.dart';
import '../model/response_model.dart';

class ProfileProvider {
  Future<LoginResponseModel?> getProfile() async {
    try {
      var response =
          await ApiHitter.shared.getApi(endPoint: EndPoints.GETP_ROFILE);
      return LoginResponseModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  apiErrorDialog({String? title, required String message}) {
    showCommonAlertSingleButtonDialog(
        context: Get.context!,
        title: title ?? StringConstants.strError.tr,
        subHeader: message,
        okPressed: () {
          Get.back();
        });
  }

  Future<ResponseModel?> logout() async {
    try {
      var response =
          await ApiHitter.shared.postApi(endPoint: EndPoints.LOGOUT, body: {});
      return ResponseModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }



  Future<LoginResponseModel?> editProfile(
      {required Map<String, dynamic> body,
        Map<String, File?>? files
      }) async {
    try {
      String user_id = await Prefs.read(Prefs.UserId);

      var response = await ApiHitter.shared.multipartCommonApi(
          endpoint:"${EndPoints.PROFILE_UPDATE}$user_id",
          requestFields: body,
          files: files);
      return LoginResponseModel.fromJson(response);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  Future<ResponseModel?> updateEmailAndMobileOtp({
    required Map<String, dynamic> body,
  }) async {
    try {
      String user_id = await Prefs.read(Prefs.UserId);

      var response = await ApiHitter.shared.postApi(
          endPoint: "${EndPoints.UPDATE_EMAIL_MOBILE}$user_id",
          body: body,
          isShowNoInternetConnectionpPopUp: true);
      return ResponseModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }
}
