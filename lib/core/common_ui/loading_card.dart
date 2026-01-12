
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../app/theme/app_color_palette.dart';
import 'app_text_view.dart';
import 'asset.dart';
import 'commonStrings.dart';
import 'common_image_widget.dart';
import 'common_loader.dart';

Widget loadCardListShimmer(bool isEnable) {
  return const CommonLoader(isLoading: true);

}

Widget DetailsShimmer(bool isEnable) {
  return const CommonLoader(isLoading: true);
}

commonColumn(
    {required String image,
    required String type,
    required String Specification}) {
  return Expanded(
    flex: 1,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AssetWidget(
          asset: Asset(type: AssetType.svg, path: image),
        ).paddingOnly(bottom: 4.h),
        AppTextWidget(
          text: type,
          style: Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
              fontSize: 10.sp,
              color: lightColorPalette.primarySwatch.shade800,
              fontWeight: FontWeight.w400,
              fontFamily: CommonStrings.sfProFont),
          textAlign: TextAlign.start,
        ).paddingOnly(bottom: 6.h),
        AppTextWidget(
          text: Specification,
          style: Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
              fontSize: 12.sp,
              color: lightColorPalette.primarySwatch.shade900,
              fontWeight: FontWeight.w500,
              fontFamily: CommonStrings.sfProFont),
          textAlign: TextAlign.start,
        )
      ],
    ),
  );
}

class RatingShimmer extends StatelessWidget {
  final bool _enabled = true;

  const RatingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const CommonLoader(isLoading: true);
  }
}

