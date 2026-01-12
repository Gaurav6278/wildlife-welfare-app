/*
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_image_widget.dart';
 import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightColorPalette.primarySwatch.shade900,
      body: Stack(
        children: [
          AssetWidget(
            asset: Asset(
                type: AssetType.png, path: ImageResource.welcome_background),
            height: 1.sh,
            width: 1.sw,
            boxFit: BoxFit.fill,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 17.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Center(
                  child: AssetWidget(
                    asset:
                        Asset(type: AssetType.png, path: ImageResource.AppLogo),
                    height: 150.h,
                    width: 164.w,
                  ),
                ),
                SizedBox(
                  height: 84.h,
                ),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    StringConstants.logIn.tr,
                    style: Theme.of(context).textTheme.headline1!.copyWith(
                        color: lightColorPalette.whiteColorPrimary.shade900,
                        fontSize: 25.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: CommonStrings.abFont),
                  ),
                ),
                SizedBox(
                  height: 232.h,
                ),
                 Container(
                    decoration: const ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          width: 1,
                          strokeAlign: BorderSide.strokeAlignCenter,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                */
/* SizedBox(
                  height: 6.h,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Nice Girl: Please select below option you want to choose.",
                    style: Theme.of(context).textTheme.headline1!.copyWith(
                        color: lightColorPalette.whiteColorPrimary.shade900,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: CommonStrings.sfProFont),
                  ),
                ),*//*

                SizedBox(
                  height: 29.h,
                ),
           */
/*     CommonButton(
                  bgColor: lightColorPalette.secondarySwatch.shade900,
                  btnText: StringConstants.logIn.tr,
                  minWidth: 1.sw,
                  onPress: () {
                    Get.toNamed(Routes.login);
                  },
                  minHeight: 52.h,
                  borderDisable: true,
                  borderColor: lightColorPalette.whiteColorPrimary.shade900,
                ),
                SizedBox(
                  height: 19.h,
                ),
                CommonButton(
                  bgColor: lightColorPalette.whiteColorPrimary.shade900,
                  btnText: StringConstants.strCreateAnAccount.tr,
                  minWidth: 1.sw,
                  onPress: () {
                    if (Get.arguments != null)
                      Get.toNamed(Routes.signup, arguments: Get.arguments);
                    else
                      Get.toNamed(Routes.signup);
                  },
                  minHeight: 52.h,
                  borderDisable: true,
                  borderColor: lightColorPalette.primarySwatch.shade900,
                ),
                SizedBox(
                  height: 19.h,
                ),
                CommonButton(
                  bgColor: lightColorPalette.primarySwatch.shade900,
                  btnText: StringConstants.strContinueWithoutLogin.tr,
                  minWidth: 1.sw,
                  onPress: () {
                    Prefs.writeObj(Prefs.loginType, "withoutLogin");
                    Get.toNamed(Routes.Dashboard);
                  },
                  minHeight: 52.h,
                  borderDisable: false,
                  borderColor: lightColorPalette.whiteColorPrimary.shade900,
                ),*//*

                SizedBox(
                  height: 52.h,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();

  }

}
*/
