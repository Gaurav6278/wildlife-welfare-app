import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/local_storage.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/image_resources.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigateToNext();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        AssetWidget(
          asset:
              Asset(type: AssetType.png, path: ImageResource.splash_background),
          height: 1.sh,
          width: 1.sw,
          boxFit: BoxFit.fill,
        ),
         Align(
            alignment: Alignment.topLeft,
            child: AssetWidget(
              asset: Asset(
                  type: AssetType.png,
                  path: ImageResource.app_logo_transparent),
              height: 176.h,
              width: 200.w,
            )).paddingOnly(top: 20.h)
      ],
    ));
  }

  Future navigateToNext() async {
    String? uUid = await Prefs.read(Prefs.UserId);
    String? token = await Prefs.read(Prefs.TOKEN);
    int? isVerified = await Prefs.read(Prefs.isVerified) ?? 0;
    CommonStrings.token = token ?? "";

    print("Check Store Value id $uUid");
    print("Check Store Value token>>> $token");
    print("Check Store Value isVerified>> $isVerified");
    Future.delayed(const Duration(seconds: 3), () {
      if (uUid != null &&
          token != null &&
          isVerified != null &&
          isVerified == 1) {
        Get.offNamed(Routes.Dashboard);
      } else {
        Get.offAllNamed(Routes.login);
      }
    });
  }
}
