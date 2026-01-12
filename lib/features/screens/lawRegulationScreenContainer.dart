import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_header.dart';
import '../../core/common_ui/common_image_widget.dart';

import '../../core/common_ui/customIconButton.dart';
import '../../core/utils/app_end_points.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';

class LawRegulationScreenContainer extends StatefulWidget {
  const LawRegulationScreenContainer({Key? key}) : super(key: key);

  @override
  State<LawRegulationScreenContainer> createState() =>
      _LawRegulationScreenContainerState();
}

class _LawRegulationScreenContainerState
    extends State<LawRegulationScreenContainer> {
  RxBool showLoader = true.obs;
  late WebViewController webviewController;

  @override
  void initState() {
    webviewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
            showLoader.value = true;
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {
            showLoader.value = false;
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(EndPoints.PDF_LAWS_REGULATION));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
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
                iconVisible: false,
                header: StringConstants.strWildlifeLawsRegulation,
                colorShape: lightColorPalette.primarySwatch.shade900),
            AssetWidget(
              asset: Asset(
                  type: AssetType.png, path: ImageResource.app_logo_color),
              height: 100.h,
              width: 164.w,
            ),
            SizedBox(height: 16.h),
            Padding(
              padding: const EdgeInsets.only(top: 100),
              child: Center(
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFF33825A),
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r)),
                  ),
                  onPressed: () {
                    setState(() {
                      downloadAndView(EndPoints.PDF_LAWS_REGULATION);
                    });
                  },
                  child: Text(
                    "View Laws & Regulations",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: lightColorPalette.whiteColorPrimary.shade900,
                          fontSize: 14.sp,
                          fontFamily: CommonStrings.sfProFont,
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                ),
              ),
            ),
            /*Center(
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: CommonButton(
                        bgColor: lightColorPalette.loginEditBackgroundColor,
                        textColor: lightColorPalette.whiteColorPrimary.shade900,
                        btnText: StringConstants.strDownload,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        minWidth: 100.w,
                        borderRadius: 20.r,
                        onPress: () async {
                          setState(() {
                            CommonFunctionality().launchUrlOnBrowser(
                                url: EndPoints.PDF_LAWS_REGULATION);
                          });
                        },
                        minHeight: 28.h,
                        borderDisable: true,
                        borderColor: lightColorPalette.secondarySwatch.shade800,
                      ),
                    ),

                  ],
                ).paddingOnly(right: 20.w),
              ),*/
          ])
        ],
      ),
    );
  }
}
