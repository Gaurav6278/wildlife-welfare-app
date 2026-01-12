import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../common_ui/commonStrings.dart';
import '../common_ui/local_storage.dart';
import '../utils/app_end_points.dart';
import '../utils/string_constants.dart';
import 'network_check.dart';

class ApiHitter extends GetConnect {
  static final ApiHitter shared = ApiHitter._internal();
  var networkCheck = NetworkCheck();

  factory ApiHitter() {
    return shared;
  }

  changeTimeoutTime({required int timeoutMinutes}) {
    timeout = Duration(minutes: timeoutMinutes);
  }

  ApiHitter._internal();

  getApi(
      {required String endPoint,
      bool isShowNoInternetConnectionpPopUp = false}) async {
    try {
      if (await networkCheck.hasNetwork()) {
        var token = await Prefs.read(Prefs.TOKEN) ?? "";
        var acceptLanguage = await Prefs.read(Prefs.selectedLang) ?? "";

        Map<String, String> headers = {
          'Accept': 'application/json',
          'Content-type': 'application/json',
          "Authorization": token,
          // 'Accept-Language': acceptLanguage.toString().toLowerCase()
        };

        print("GET URL : ${EndPoints.BASE_URL + endPoint}");
        print("TOKEN : $token");

        var response =
            await get(EndPoints.BASE_URL + endPoint, headers: headers);

        print("RESPONSE ($endPoint) >>>>>>> ${response.body}");

        return responseParser(response: response);
      } else {
        if (isShowNoInternetConnectionpPopUp) {
          networkCheck.noInternetConnectionDialog();
        }
      }
    } catch (e) {
      print(e.toString());
    }
  }

  //states and districts raw api for debugging
  getApiRaw({
    required String endPoint,
    bool isShowNoInternetConnectionpPopUp = false,
  }) async {
    if (await networkCheck.hasNetwork()) {
      var token = await Prefs.read(Prefs.TOKEN) ?? "";

      Map<String, String> headers = {
        'Accept': 'application/json',
        'Content-type': 'application/json',
        "Authorization": token,
      };

      var response = await get(EndPoints.BASE_URL + endPoint, headers: headers);

      print("RAW RESPONSE ($endPoint) >>>>>>> ${response.body}");
      return response;
    }
  }

  Future<http.Response?> getBinaryApi({
    required String endPoint,
    Map<String, dynamic> queryParams = const {},
    bool isShowNoInternetConnectionpPopUp = false,
  }) async {
    try {
      if (await networkCheck.hasNetwork()) {
        var token = await Prefs.read(Prefs.TOKEN) ?? "";
        var acceptLanguage = await Prefs.read(Prefs.selectedLang) ?? "";

        Map<String, String> headers = {
          'Accept': 'application/pdf', // Set to accept PDF
          "Authorization": token,
          // 'Accept-Language': acceptLanguage.toString().toLowerCase()
        };

        var uri = Uri.parse(EndPoints.BASE_URL + endPoint);
        if (queryParams.isNotEmpty) {
          uri = uri.replace(queryParameters: queryParams);
        }

        print("GET BINARY URL : $uri");
        print("TOKEN : $token");

        var response = await http.get(
          uri,
          headers: headers,
        );

        print("RESPONSE ($endPoint) >>>>>>> Status: ${response.statusCode}");

        if (response.statusCode == 200) {
          return response;
        } else {
          apiErrorDialog(
              message: response.reasonPhrase ??
                  StringConstants.strSometingWentWrong);
          return null;
        }
      } else {
        if (isShowNoInternetConnectionpPopUp) {
          networkCheck.noInternetConnectionDialog();
        }
        return null;
      }
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  deleteApi(
      {required String endPoint,
      bool isShowNoInternetConnectionpPopUp = false}) async {
    try {
      if (await networkCheck.hasNetwork()) {
        var token = await Prefs.read(Prefs.TOKEN) ?? "";
        var acceptLanguage = await Prefs.read(Prefs.selectedLang) ?? "";

        Map<String, String> headers = {
          'Accept': 'application/json',
          'Content-type': 'application/json',
          "Authorization": token,
          'Accept-Language': acceptLanguage.toString().toLowerCase()
        };

        print("GET URL : ${EndPoints.BASE_URL + endPoint}");
        print("TOKEN : $token");

        var response =
            await delete(EndPoints.BASE_URL + endPoint, headers: headers);

        print("RESPONSE ($endPoint) >>>>>>> ${response.body}");

        return responseParser(response: response);
      } else {
        if (isShowNoInternetConnectionpPopUp) {
          networkCheck.noInternetConnectionDialog();
        }
      }
    } catch (e) {
      print(e.toString());
    }
  }

  postApi({
    required String endPoint,
    Function(Response response)? onPressErrorOkButton,
    required Map<String, dynamic> body,
    bool isShowNoInternetConnectionpPopUp = false,
  }) async {
    try {
      if (await networkCheck.hasNetwork()) {
        var token = await Prefs.read(Prefs.TOKEN) ?? "";
        // var acceptLanguage = await Prefs.read(Prefs.selectedLang) ?? "";

        Map<String, String> headers = {
          'Accept': 'application/json',
          'Content-type': 'application/json',
          "Authorization": token ?? "",
          // 'Accept-Language': acceptLanguage.toString().toLowerCase()
        };

        print("POST URL : ${EndPoints.BASE_URL + endPoint}");
        print("TOKEN : $token");
        print("REQUEST ($endPoint) >>>>>>> $body");

        var response =
            await post(EndPoints.BASE_URL + endPoint, body, headers: headers);
        print("RESPONSE ($endPoint) >>>>>>> ${response.body}");

        return responseParser(
            response: response, onPressErrorOkButton: onPressErrorOkButton);
      } else {
        if (isShowNoInternetConnectionpPopUp) {
          networkCheck.noInternetConnectionDialog();
        }
      }
    } catch (e) {
      print(e.toString());
    }
  }

  putApi(
      {required String endPoint,
      required dynamic body,
      bool isShowNoInternetConnectionpPopUp = false}) async {
    try {
      if (await networkCheck.hasNetwork()) {
        var token = await Prefs.read(Prefs.TOKEN) ?? "";
        var acceptLanguage = await Prefs.read(Prefs.selectedLang) ?? "";

        Map<String, String> headers = {
          'Accept': 'application/json',
          'Content-type': 'application/json',
          "Authorization": token,
          'Accept-Language': acceptLanguage.toString().toLowerCase()
        };
        print("PUT URL : ${EndPoints.BASE_URL + endPoint}");
        print("TOKEN : $token");
        print("REQUEST ($endPoint) >>>>>>> $body");

        var response =
            await put(EndPoints.BASE_URL + endPoint, body, headers: headers);
        print("RESPONSE ($endPoint) >>>>>>> ${response.body}");

        return responseParser(response: response);
      } else {
        if (isShowNoInternetConnectionpPopUp) {
          networkCheck.noInternetConnectionDialog();
        }
      }
    } catch (e) {
      print(e.toString());
    }
  }

  multipartCommonApi(
      {required String endpoint,
      required Map<String, dynamic> requestFields,
      Function(Response response)? onPressErrorOkButton,
      Map<String, File?>? files,
      bool isShowNoInternetConnectionpPopUp = false}) async {
    try {
      if (await networkCheck.hasNetwork()) {
        var pathUrl;

        var request = http.MultipartRequest(
          'POST',
          Uri.parse(EndPoints.BASE_URL + endpoint),
        );
        var token = await Prefs.read(Prefs.TOKEN) ?? "";
        print("POST MULTIPART token : $token");

        Map<String, String> headers = {
          'Accept': 'application/json',
          'Content-type': 'application/json',
          "Authorization": token ?? "",
        };
        request.headers.addAll(headers);

        requestFields.forEach((key, value) {
          request.fields[key] = value.toString();
        });
        print("POST MULTIPART URL : ${EndPoints.BASE_URL + endpoint}");
        print(
            "REQUEST MULTIPART :  $EndPoints.VERIFY_OTP >>>>>>> ${request.fields}");
        files?.forEach((fieldName, file) {
          if (file != null) {
            print(
                "REQUEST MULTIPART FilePath:  $EndPoints.VERIFY_OTP >>>>>>>${file.path.split("/").last}");

            request.files.add(http.MultipartFile.fromBytes(
                fieldName, file.readAsBytesSync(),
                filename: file.path.split("/").last));
          }
        });

        try {
          var updateRequest = await request.send();

          await updateRequest.stream
              .transform(utf8.decoder)
              .listen((value) async {
            var response = json.decode(value);
            print("POST URL : $response");

            if (response == null) {
              var errorText = response.statusText ?? "";
              print("Response Error : $errorText");
              if (errorText.toLowerCase().contains("timed out")) {
                apiErrorDialog(
                    message: StringConstants
                        .strPleaseCheckYourInternetConnectivity.tr);
              } else {
                apiErrorDialog(message: StringConstants.strSometingWentWrong);
              }
            } else {
              var statusCode = int.tryParse(response["code"].toString()) ?? 0;
              var message = response["message"]?.toString() ?? "";
              var error = response["error"]?.toString() ?? "";
              if (statusCode == 401) {
                // sessionExpiredDialog();
              } else if (statusCode == 404) {
                apiErrorDialog(
                    message: message.isNotEmpty
                        ? message
                        : StringConstants.strSometingWentWrong);
              } else if (statusCode == 403 || statusCode == 500) {
                apiErrorDialog(
                    message: message.isNotEmpty
                        ? message
                        : (error.isNotEmpty
                            ? error
                            : StringConstants.strSometingWentWrong));
              } else if (statusCode == 200 ||
                  statusCode == 201 ||
                  statusCode == 202) {
                pathUrl = response;
              } else {
                apiErrorDialog(
                    message: message.isNotEmpty
                        ? message
                        : StringConstants.strSometingWentWrong,
                    okButtonPressed: () {
                      if (onPressErrorOkButton != null) {
                        onPressErrorOkButton(response);
                      }
                    });
              }
            }
          });
          return pathUrl;
        } catch (e) {
          print("Error: $e");
        }
      } else {
        if (isShowNoInternetConnectionpPopUp) {
          networkCheck.noInternetConnectionDialog();
        }
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  multipartPostApi(
      {required String endPoint,
      required String imagePath,
      bool isShowNoInternetConnectionpPopUp = false}) async {
    try {
      if (await networkCheck.hasNetwork()) {
        var request = http.MultipartRequest(
            'POST', Uri.parse(EndPoints.BASE_URL + endPoint));

        var token = await Prefs.read(Prefs.TOKEN) ?? "";
        var acceptLanguage = await Prefs.read(Prefs.selectedLang) ?? "";

        Map<String, String> headers = {
          'Accept': 'application/json',
          'Content-type': 'application/json',
          "Authorization": token,
          'Accept-Language': acceptLanguage.toString().toLowerCase()
        };
        request.headers.addAll(headers);

        print("MULTIPART URL : ${EndPoints.BASE_URL + endPoint}");
        print("TOKEN : $token");
        print("REQUEST ($endPoint) >>>>>>> $imagePath");

        if (imagePath.isNotEmpty) {
          request.files.add(http.MultipartFile.fromBytes(
              'files', File(imagePath).readAsBytesSync(),
              filename: imagePath.split("/").last));
        }

        var updateRequest = await request.send();

        updateRequest.stream.transform(utf8.decoder).listen((value) {
          var jsondata = json.decode(value);
          print("RESPONSE ($endPoint) >>>>>>> $jsondata");

          int statusCode = int.tryParse(jsondata['code'].toString()) ?? 0;
          var message = jsondata["message"]?.toString() ?? "";
          var error = jsondata["error"]?.toString() ?? "";
          if (statusCode == 401) {
            // sessionExpiredDialog();
          } else if (statusCode == 404) {
            apiErrorDialog(
                message: message.isNotEmpty
                    ? message
                    : StringConstants.strSometingWentWrong);
          } else if (statusCode == 403 || statusCode == 500) {
            apiErrorDialog(
                message: message.isNotEmpty
                    ? message
                    : (error.isNotEmpty
                        ? error
                        : StringConstants.strSometingWentWrong));
          } else if (statusCode == 200 ||
              statusCode == 201 ||
              statusCode == 202) {
            return jsondata;
          } else {
            apiErrorDialog(
                message: message.isNotEmpty
                    ? message
                    : StringConstants.strSometingWentWrong);
          }
        });
      } else {
        if (isShowNoInternetConnectionpPopUp) {
          networkCheck.noInternetConnectionDialog();
        }
      }
    } catch (e) {
      print(e.toString());
    }
  }

  responseParser(
      {required Response response,
      Function(Response response)? onPressErrorOkButton}) {
    if (response.hasError && response.body == null) {
      var errorText = response.statusText ?? "";
      print("Response Error : $errorText");
      if (errorText.toLowerCase().contains("timed out")) {
        apiErrorDialog(
            message: StringConstants.strPleaseCheckYourInternetConnectivity.tr);
      } else {
        apiErrorDialog(message: StringConstants.strSometingWentWrong);
      }
    } else {
      var statusCode =
          int.tryParse(response.body["code"]?.toString() ?? "0") ?? 0;
      var message = response.body["message"]?.toString() ?? "";
      var error = response.body["error"]?.toString() ?? "";
      if (statusCode == 401) {
        // sessionExpiredDialog();
      } else if (statusCode == 404) {
        apiErrorDialog(
            message: message.isNotEmpty
                ? message
                : StringConstants.strSometingWentWrong);
      } else if (statusCode == 403 || statusCode == 500) {
        apiErrorDialog(
            message: message.isNotEmpty
                ? message
                : (error.isNotEmpty
                    ? error
                    : StringConstants.strSometingWentWrong));
      } else if (statusCode == 200 || statusCode == 201 || statusCode == 202) {
        return response;
      } else {
        apiErrorDialog(
            message: message.isNotEmpty
                ? message
                : StringConstants.strSometingWentWrong,
            okButtonPressed: () {
              if (onPressErrorOkButton != null) onPressErrorOkButton(response);
            });
      }
    }
  }
}

apiErrorDialog(
    {String? title, required String message, Function()? okButtonPressed}) {
  showCommonAlertSingleButtonDialog(
      context: Get.context!,
      title: title ?? StringConstants.strError.tr,
      subHeader: "$message\nPlease try again after some time.",
      okPressed: () {
        Get.back();
        if (okButtonPressed != null) okButtonPressed();
      });
}
