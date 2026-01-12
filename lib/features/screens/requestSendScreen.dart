import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_header.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/customIconButton.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';

class RequestSendScreen extends StatefulWidget {
  const RequestSendScreen({Key? key}) : super(key: key);

  @override
  State<RequestSendScreen> createState() => _RequestSendScreenState();
}

class _RequestSendScreenState extends State<RequestSendScreen> {
  var arguments = Get.arguments;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2000), () {
      Get.offAllNamed(Routes.Dashboard);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
            alignment: Alignment.center,
            children: [
              AssetWidget(
                asset: Asset(
                    type: AssetType.png,
                    path: ImageResource.request_send_background),
                height: 1.sh,
                width: 1.sw,
                boxFit: BoxFit.fill,
              ),
              Align(
                alignment: Alignment.center,
                child: Text(
                  StringConstants.strRequestSendSuccessfully,
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(
                      color: lightColorPalette.whiteColorPrimary.shade900,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: CommonStrings.abFont),
                  textAlign: TextAlign.center,
                ),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: CustomIconButton(
                  icon: AssetWidget(
                    asset: Asset(
                        type: AssetType.svg, path: ImageResource.arrowDouble),
                    height: 26.h,
                    width: 30.w,
                  ).paddingOnly(bottom: 20.h),
                  onPressed: () {
                    Get.back();
                  },
                ),
              )
            ],
          )

    );
  }
}
