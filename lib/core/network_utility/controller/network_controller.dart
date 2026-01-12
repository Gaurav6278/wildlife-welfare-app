import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../common_ui/commonStrings.dart';
import '../../utils/string_constants.dart';

class NetworkController extends GetxController {
  RxInt connectionStatus = 0.obs;
  final Connectivity _connectivity = Connectivity();

  StreamSubscription<List<ConnectivityResult>>?
      _connectivitySubscription;

  @override
  void onInit() {
    super.onInit();
    initConnectivity();

    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(updateConnectionStatus);

    print("Value of connection is ${connectionStatus.value}");
  }

  /// Initial connectivity check
  Future<void> initConnectivity() async {
    try {
      final List<ConnectivityResult> results =
          await _connectivity.checkConnectivity();
      updateConnectionStatus(results);
    } on PlatformException catch (e) {
      print("Connectivity error: ${e.toString()}");
    }
  }

  /// Updated method to accept List<ConnectivityResult>
  void updateConnectionStatus(List<ConnectivityResult> results) async {
    print("connectivityResult : $results");

    final bool hasConnection = results.any(
      (result) =>
          result == ConnectivityResult.wifi ||
          result == ConnectivityResult.mobile ||
          result == ConnectivityResult.ethernet,
    );

    connectionStatus.value = hasConnection ? 1 : 0;

    if (!hasConnection) {
      Get.snackbar(
        StringConstants.strNoInternetConnection.tr,
        StringConstants.strPleaseCheckYourInternetConnectivity.tr,
      );
    }

    print("Connection Status is ${connectionStatus.value}");
    connectionStatus.refresh();
  }

  noInternetConnectionDialog() {
    showCommonAlertSingleButtonDialog(
      context: Get.context!,
      title: StringConstants.strNoInternetConnection.tr,
      subHeader:
          StringConstants.strPleaseCheckYourInternetConnectivity.tr,
      okPressed: () {
        Get.back();
      },
    );
  }

  @override
  void onClose() {
    _connectivitySubscription?.cancel();
    super.onClose();
  }
}
