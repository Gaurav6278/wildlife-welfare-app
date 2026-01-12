import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/common_ui/local_storage.dart';
import '../../core/utils/string_constants.dart';
import '../../main.dart';

class LanguageController extends GetxController {
  RxList<String> langList = <String>[].obs;
  RxString selectedLang = StringConstants.strLangauge.obs;
  RxString title = "".obs;
  RxString type = "".obs;
  var arguments = Get.arguments;

  @override
  void onInit() {
    getArguments();
    super.onInit();
  }

  getArguments() {
    if (arguments != null) {
      type.value = arguments?[GetArgumentConstants.type] ?? "";
    }
    if (type.value == TypeIdConst.dos) {
      title.value = StringConstants.strDos.tr;
      langList.value= [
        StringConstants.strDosList1.tr,
        StringConstants.strDosList2.tr,
        StringConstants.strDosList3.tr,
        StringConstants.strDosList4.tr,
        StringConstants.strDosList5.tr,
        StringConstants.strDosList6.tr
      ];

    } else if (type.value == TypeIdConst.dont) {
      title.value = StringConstants.strDonts.tr;
      langList.value=[
        StringConstants.strDontsList1.tr,
        StringConstants.strDontsList2.tr,
        StringConstants.strDontsList3.tr,
        StringConstants.strDontsList4.tr,
        StringConstants.strDontsList5.tr,
        StringConstants.strDontsList6.tr,
        StringConstants.strDontsList7.tr
      ];
    } else if (type.value == TypeIdConst.precaution) {
      title.value = StringConstants.strPrecaution.tr;
      langList.value=[
        StringConstants.strPrecautionList1.tr,
        StringConstants.strPrecautionList2.tr,
        StringConstants.strPrecautionList3.tr,
        StringConstants.strPrecautionList4.tr,
        StringConstants.strPrecautionList5.tr,
        StringConstants.strPrecautionList6.tr,
        StringConstants.strPrecautionList7.tr
      ];
    }
  }

  void saveLanguage() {
    String? language = Prefs.read(Prefs.selectedLang);
    print("splash language $language");
    if (language != "en") {
      var locale = const Locale('en');
      print(locale);
      Get.updateLocale(locale);
      Prefs.write(Prefs.selectedLang, "en");
      print("Language is English");
    } else {
      print("Language is Marathi");
      localization.translate('mr');
      var locale = const Locale('mr');
      print(locale);
      Get.updateLocale(locale);
      Prefs.write(Prefs.selectedLang, "mr");
    }
    title.refresh();
    langList.refresh();
    getArguments();
  }


}
