import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/common_ui/local_storage.dart';
import '../../core/fixtures/routes.dart';
import '../../core/network_utility/controller/network_controller.dart';
import '../../core/utils/string_constants.dart';
import '../model/login_response_model.dart';
import '../provider/profile_provider.dart';

class DashboardScreenController extends GetxController
    with WidgetsBindingObserver {
  ProfileProvider profileProvider = ProfileProvider();

  DashboardScreenController({required this.profileProvider});

  Rx<ProfileData> profileData = ProfileData().obs;

  RxString currentSelection = AppTabConst.strAboutWWS.obs;
  RxBool showLoader = false.obs;

  TextEditingController numberTextController = TextEditingController();
  RxBool phoneNumberError = false.obs;
  RxString identifier = "".obs;
  FocusNode numberNode = FocusNode();

  TextEditingController emailController = TextEditingController();
  RxBool emailError = false.obs;

  var networkController = Get.put(NetworkController());

  @override
  void onInit() async {
    WidgetsBinding.instance.addObserver(this);
    super.onInit();
    checkLanguage();
  }

  void checkLanguage() async {
    String? language = await Prefs.read(Prefs.selectedLang);
    print("splash language $language");

    var locale = const Locale('en');
    print(locale);
    Get.updateLocale(locale);
    Prefs.write(Prefs.selectedLang, "en");
    print("Language is English");
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {}

  Future getProfile() async {
    showLoader.value = true;
    LoginResponseModel? response = await profileProvider.getProfile();
    if (response != null) {
      showLoader.value = false;

      profileData.value = response.data ?? ProfileData();
      Prefs.write(Prefs.Name, profileData.value.name ?? "");
      Prefs.write(Prefs.UserEmail, profileData.value.email.toString());
      Prefs.write(Prefs.UserPhone, profileData.value.phone ?? "");
      Prefs.write(Prefs.DOB, profileData.value.dob ?? "");
      Prefs.write(Prefs.City, profileData.value.city ?? "");
      Prefs.write(Prefs.Address, profileData.value.address ?? "");
      Prefs.write(Prefs.State, profileData.value.state ?? "");
      Prefs.write(Prefs.Qualification, profileData.value.qualification ?? "");
      Prefs.write(Prefs.Gender, profileData.value.gender ?? "");
      Prefs.write(Prefs.ProfilePhoto, profileData.value.profilePhoto ?? "");
      Prefs.write(Prefs.isVerified, profileData.value.verified ?? 0);
    } else {
      showLoader.value = false;
    }
  }

  logoutApi() async {
    showLoader.value = true;

    await profileProvider.logout().catchError((onError) {
      showLoader.value = false;
      print("onError>> ${onError.toString()}");
      Prefs.erase();

      Get.offAllNamed(Routes.login);
    }).then((response) async {
      if (response!.status == 1) {
        showLoader.value = false;

        Prefs.erase();

        Get.offAllNamed(Routes.login, arguments: null);

        print("response success ${response.toJson()}");
      } else {
        showLoader.value = false;
        Prefs.erase();

        Get.offAllNamed(Routes.login);
        print("response failure ${response.toJson()}");
      }
    }).catchError((onError) {
      showLoader.value = false;
      Prefs.erase();
      Get.offAllNamed(Routes.login);
    });
  }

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
      await profileProvider
          .updateEmailAndMobileOtp(body: map)
          .catchError((onError) {
        showLoader.value = false;
      }).then((response) async {
        if (response?.code == 200) {
          showLoader.value = false;
          print("response success ${response?.toJson()}");
          var result = await Get.toNamed(Routes.CodeVerificationScreen,
              arguments: {
                "identifier": emailController.text.toString(),
                "OTP": response?.otp
              });
          if (result != null && result["update"] != null) {
            getProfile();
          }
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
      await profileProvider
          .updateEmailAndMobileOtp(body: map)
          .catchError((onError) {
        showLoader.value = false;
      }).then((response) async {
        if (response?.code == 200) {
          showLoader.value = false;
          print("response success ${response?.toJson()}");
          var result = await Get.toNamed(Routes.CodeVerificationScreen,
              arguments: {
                "identifier": numberTextController.text.toString(),
                "OTP": response?.otp
              });
          if (result != null && result["update"] != null) {
            getProfile();
          }
        } else {
          showLoader.value = false;
        }
      });
    }
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }
}
