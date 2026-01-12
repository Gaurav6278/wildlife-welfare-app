import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
 import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_button.dart';
import '../../core/common_ui/common_header.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/local_storage.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../../main.dart';

class WWSWorkScreenContainer extends StatelessWidget {
   WWSWorkScreenContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          AssetWidget(
            asset: Asset(
                type: AssetType.png, path: ImageResource.main_background),
            height: 1.sh,
            width: 1.sw,
            boxFit: BoxFit.fill,
          ),
          Column(children: [
            CommonHomeScreenHeaderWidget(
              iconVisible: false,
                header: StringConstants.strWWSWork.tr,
                colorShape: lightColorPalette.primarySwatch.shade900),
            AssetWidget(
              asset: Asset(
                  type: AssetType.png,
                  path: ImageResource.app_logo_color),
              height: 100.h,
              width: 164.w,
            ),
            Expanded(
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: CommonButton(
                        bgColor: lightColorPalette.loginEditBackgroundColor,
                        textColor: lightColorPalette.whiteColorPrimary.shade900,
                        btnText: StringConstants.strLangauge.tr,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        minWidth: 100.w,
                        borderRadius: 20.r,
                        onPress: () async {
                          String? language = Prefs.read(Prefs.selectedLang);
                          print("splash language $language");
                          if (language != "en") {
                            var locale = const Locale('en');
                            Get.updateLocale(locale);
                            Prefs.write(Prefs.selectedLang, "en");
                            print("Language is English");
                          } else {
                            print("Language is Marathi");
                            localization.translate('mr');
                            var locale = const Locale('mr');
                            Get.updateLocale(locale);
                            Prefs.write(Prefs.selectedLang, "mr");
                          }                        },
                        minHeight: 28.h,
                        borderDisable: true,
                        borderColor: lightColorPalette.secondarySwatch.shade800,
                      ),
                    ),
                    Expanded(
                        child: ListView.builder(
                            padding: EdgeInsets.zero,
                            ///  controller: controller.listController,
                            itemCount:langList.length,
                            physics: const AlwaysScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              return listViewItemWidget(
                                  index: index, itemList: langList);
                            })),
                  ],
                ).paddingAll(20.w),
              ),
            ),
          ])
        ],
      ),
    );
  }
  var langList=[
  StringConstants.strWWSWorkList1.tr,
  StringConstants.strWWSWorkList2.tr,
  StringConstants.strWWSWorkList3.tr,
  StringConstants.strWWSWorkList4.tr,
  StringConstants.strWWSWorkList5.tr,
  StringConstants.strWWSWorkList6.tr,
  StringConstants.strWWSWorkList7.tr,
  StringConstants.strWWSWorkList8.tr
  ];
  listViewItemWidget({required int index, required List<String> itemList}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.topLeft,
          width: 5.w,
          height: 5.h,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black,
          ),
        ).paddingOnly(top: 5.h),
        SizedBox(
          width: 10.w,
        ),
        Expanded(
          child: AppTextWidget(
            text: itemList[index],
            style: Theme.of(Get.context!).textTheme.titleMedium!.copyWith(
                fontSize: 12.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontFamily: CommonStrings.abFont),
            textAlign: TextAlign.start,
            maxLines: 10,
          ),
        )
      ],
    ).marginSymmetric(vertical: 10.h);
  }

}
