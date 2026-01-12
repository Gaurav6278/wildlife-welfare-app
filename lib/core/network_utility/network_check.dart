import 'dart:developer';
import 'dart:io';


import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

import '../common_ui/commonStrings.dart';
import '../utils/string_constants.dart';

class NetworkCheck {
  Future<bool> isInternetAvailable() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    print("connectivityResult : $connectivityResult");
    if (connectivityResult == ConnectivityResult.mobile) {
      return true;
    }
    else if (connectivityResult == ConnectivityResult.wifi) {
      return true;
    }
    return false;
  }

  noInternetConnectionDialog() {
    showCommonAlertSingleButtonDialog(
        context: Get.context!,
        title: StringConstants.strNoInternetConnection.tr,
        subHeader: StringConstants.strPleaseCheckYourInternetConnectivity.tr,
        okPressed: () {
          Get.back();
        });
  }

  Future<bool> hasNetwork() async {
    try {
      List<InternetAddress> result = await InternetAddress.lookup('google.com');
      log("Internet connection Status : $result");

      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (e) {
      log("Internet connection Error: $e");
      return false;
    }
  }
}
