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
import '../../core/fixtures/routes.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../../main.dart';

class FirstAidScreen extends StatefulWidget {
  const FirstAidScreen({Key? key}) : super(key: key);

  @override
  State<FirstAidScreen> createState() => _FirstAidScreenState();
}

class _FirstAidScreenState extends State<FirstAidScreen> {
  List<String> itemType = [];

  @override
  void initState() {
    refreshItemList();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    refreshItemList(); // Reload list when dependencies change (e.g., when returning back)
  }

  void refreshItemList() {
    setState(() {
      itemType = [
        StringConstants.strSnakeBite1.tr,
        StringConstants.strSnakeBite2.tr,
        StringConstants.strSnakeBite3.tr,
        StringConstants.strSnakeBite4.tr,
        StringConstants.strSnakeBite5.tr,
        StringConstants.strSnakeBite6.tr,
      ];
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AssetWidget(
            asset:
                Asset(type: AssetType.png, path: ImageResource.main_background),
            height: 1.sh,
            width: 1.sw,
            boxFit: BoxFit.fill,
          ),
          Column(children: [
            CommonHomeScreenHeaderWidget(
                header: StringConstants.strSnakeBiteFirstAid,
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
                        },
                        minHeight: 28.h,
                        borderDisable: true,
                        borderColor: const Color(0xFF385399),
                      ),
                    ),
                    Expanded(
                        child: /*categoryListView(itemList,textController)*/
                            ListView.builder(
                                padding: EdgeInsets.zero,

                                ///  controller: controller.listController,
                                itemCount: itemType.length,
                                physics: const AlwaysScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return listViewItemWidget(
                                      index: index, itemList: itemType);
                                })),
                    AssetWidget(
                      asset: Asset(
                          type: AssetType.png, path: ImageResource.first_aid1),
                      width: 1.sw,
                      boxFit: BoxFit.fill,
                    ),
                    SizedBox(height: 20.h),
                    AssetWidget(
                      asset: Asset(
                          type: AssetType.png, path: ImageResource.first_aid2),
                      width: 1.sw,
                      boxFit: BoxFit.fill,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonButton(
                          bgColor: lightColorPalette.loginEditBackgroundColor,
                          textColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                          btnText: StringConstants.strDos.tr,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          minWidth: 100.w,
                          borderRadius: 15.r,
                          onPress: () async {
                         Get.toNamed(
                                Routes.IntructionDetailsScreen,
                                arguments: {
                                  GetArgumentConstants.type: TypeIdConst.dos,
                                });

                          },
                          minHeight: 28.h,
                          borderDisable: true,
                          borderColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                        ),
                        CommonButton(
                          bgColor: lightColorPalette.loginEditBackgroundColor,
                          textColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                          btnText: StringConstants.strDonts.tr,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          minWidth: 100.w,
                          borderRadius: 15.r,
                          onPress: () async {
                            Get.toNamed(Routes.IntructionDetailsScreen,
                                arguments: {
                                  GetArgumentConstants.type: TypeIdConst.dont,
                                });
                          },
                          minHeight: 28.h,
                          borderDisable: true,
                          borderColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                        ),
                        CommonButton(
                          bgColor: lightColorPalette.loginEditBackgroundColor,
                          textColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                          btnText: StringConstants.strPrecaution.tr,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          minWidth: 100.w,
                          borderRadius: 15.r,
                          onPress: () async {
                            Get.toNamed(Routes.IntructionDetailsScreen,
                                arguments: {
                                  GetArgumentConstants.type:
                                      TypeIdConst.precaution,
                                });
                          },
                          minHeight: 28.h,
                          borderDisable: true,
                          borderColor:
                              lightColorPalette.whiteColorPrimary.shade900,
                        ),
                      ],
                    ),
                  ],
                ).paddingOnly(left: 20.w, right: 20.w, top: 20.h),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Text(
                StringConstants.strAmbulance.tr,
                style: Theme.of(context).textTheme.displayLarge!.copyWith(
                    color: lightColorPalette.whiteColorPrimary.shade900,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: CommonStrings.abFont),
              ),
            ).paddingOnly(bottom: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  StringConstants.strMobile1,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: lightColorPalette.whiteColorPrimary.shade900,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: CommonStrings.abFont),
                ),
                Text(
                  StringConstants.strMobile2,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: lightColorPalette.whiteColorPrimary.shade900,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: CommonStrings.abFont),
                ),
                Text(
                  StringConstants.strMobile3,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: lightColorPalette.whiteColorPrimary.shade900,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: CommonStrings.abFont),
                ),
                Text(
                  StringConstants.strMobile4,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: lightColorPalette.whiteColorPrimary.shade900,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: CommonStrings.abFont),
                )
              ],
            ),
            SizedBox(
              height: 5.h,
            )
          ])
        ],
      ),
    );
  }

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
    ).marginSymmetric(vertical: 5.h);
  }
}
