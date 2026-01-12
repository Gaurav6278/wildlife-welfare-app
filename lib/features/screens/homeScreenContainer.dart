import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_button.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/customIconButton.dart';
import '../../core/fixtures/routes.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../model/home_list_model.dart';

class HomeScreenContainer extends StatelessWidget {
  const HomeScreenContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          AssetWidget(
            asset:
                Asset(type: AssetType.png, path: ImageResource.home_background),
            height: 1.sh,
            width: 1.sw,
            boxFit: BoxFit.fill,
          ),
          Center(
            child: ListView(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: CustomIconButton(
                    icon: AssetWidget(
                      color: lightColorPalette.whiteColorPrimary.shade900,
                      asset: Asset(
                          type: AssetType.svg, path: ImageResource.bellDark),
                    ),
                    onPressed: () {
                      Get.toNamed(Routes.NotificationListScreen);
                    },
                  ),
                ).paddingOnly(right: 20.w),
                AssetWidget(
                  height: 100.h,
                  width: 164.w,
                  asset: Asset(
                    type: AssetType.png,
                    path: ImageResource.app_logo_transparent,
                  ),
                ),
                SizedBox(height: 15.h),
                AppTextWidget(
                  text: StringConstants.strHome.tr,
                  style: Theme.of(Get.context!)
                      .textTheme
                      .displayLarge!
                      .copyWith(
                          fontSize: 25.sp,
                          color: lightColorPalette.whiteColorPrimary.shade900,
                          fontWeight: FontWeight.w600,
                          fontFamily: CommonStrings.sfProFont),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 30.h),
                categoryListView(),
                SizedBox(height: 5.h)
              ],
            ),
          )
        ],
      ),
    );
  }

  categoryListView() {
    return ListView(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: List.generate(categoryList.length, (index) {
        return gridviewItemWidget(index: index);
      }),
    );
  }

  gridviewItemWidget({required int index}) {
    return CommonButton(
            bgColor: lightColorPalette.loginEditBackgroundColor,
            textColor: lightColorPalette.whiteColorPrimary.shade900,
            btnText: categoryList[index].title.tr,
            fontSize: 13.sp,
            fontWeight: FontWeight.w400,
            minWidth: 1.sw,
            borderRadius: 10.r,
            onPress: () async {
              switch (categoryList[index].type) {
                case AppModules.animal:
                  await Get.toNamed(Routes.AnimalEntry);
                  break;
                case AppModules.reptile:
                  await Get.toNamed(Routes.ReptileEntry);
                  break;
                case AppModules.kills:
                  await Get.toNamed(Routes.RoadKillsEntry);
                  break;
                case AppModules.patient:
                  await Get.toNamed(Routes.SnakeBiteEntry);
                  break;
                case AppModules.panchnama:
                  await Get.toNamed(Routes.FetchPanchnamaList);
                  break;
                case AppModules.aid:
                  await Get.toNamed(Routes.FirstAidScreen);
                  break;
              }
            },
            minHeight: 42.h,
            borderDisable: false,
            borderColor: lightColorPalette.primarySwatch.shade900)
        .paddingSymmetric(horizontal: 50.w, vertical: 10.h);
  }
}
