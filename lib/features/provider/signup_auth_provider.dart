import 'dart:developer';

import 'package:get/get.dart';

import '../../core/network_utility/api_hitter.dart';
import '../../core/utils/app_end_points.dart';
import '../model/response_data_model.dart';


class SignUpProvider{
  Future<ResponseDataModel?> signUp({
    required String phone,
    required String email
  }) async {
    try {
      var response = await ApiHitter.shared.postApi(
          endPoint: EndPoints.REGISTER,
          body: {
         //   "phone": phone,
            "email": email
          }
      );
      return ResponseDataModel.fromJson(response.body);
    } catch (e) {
      log("Error>> ${e.toString()}");
    }
    return null;
  }

  dynamic errorHandler(Response? response) {
    print("comming here ${response.toString()}");
    switch (response?.statusCode) {
      case 200:
      case 201:
      case 202:
        var responseJson = response?.body.toString();
        return responseJson;
      case 500:
        throw "Server Error pls retry later";
      case 403:
        throw 'Error occurred pls check internet and retry.';
       default:
        throw 'Error occurred retry';
    }
  }
}
