import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wildlife_welfare/features/screens/profileScreenContainer.dart';
import 'package:wildlife_welfare/features/screens/wwsWorkScreenContainer.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/network_utility/view/no_internet_connection_screen.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/dashboardScreenController.dart';
import 'homeScreenContainer.dart';
import 'lawRegulationScreenContainer.dart';

class DashboardScreen extends GetView<DashboardScreenController> {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        if (didPop) {
          return;
        }
        final bool shouldPop = await showCommonAlertDialog(
                context: context,
                title: 'Exit',
                subHeader:
                    'Are you sure you want to exit from Wildlife Welfare society App',
                onNoPressed: () {
                  Navigator.pop(context, false);
                },
                onYesPressed: () {
                  Navigator.pop(context, true);
                }) ??
            false;
        if (context.mounted && shouldPop) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: lightColorPalette.whiteColorPrimary.shade700,
        body: Obx(() {
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /*   Container(
                height: 88.h,
                width: 1.sw,
               decoration: const BoxDecoration(
                   color: Color(0xFF153D16),
                   borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(100),
                      bottomRight: Radius.circular(100))),
                child: Row(
                  children: [

                    SizedBox(
                      width: MediaQuery.of(Get.context!).size.width * 0.2,
                      child: Align(
                        alignment: Alignment.center,
                        child: CustomIconButton(
                          padding: EdgeInsets.only(left: 16.w),
                          icon: AssetWidget(
                            asset: Asset(
                              type: AssetType.png,
                              path: ImageResource.app_logo_transparent,
                            ),
                          ),
                          onPressed: () {},
                        ),
                      ).paddingOnly( ),
                    ),
                    SizedBox(
                      width: MediaQuery.of(Get.context!).size.width * 0.6,
                      child: Center(
                        child: AppTextWidget(
                          text: "Home",
                          style:
                              Theme.of(Get.context!).textTheme.headline1!.copyWith(
                                    color: Colors.white,
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: CommonStrings.sfProFont,
                                  ),
                          textAlign: TextAlign.center,
                        ).paddingOnly(top: 56.h, bottom: 11.h),
                      ),
                    )
                  ],
                ),
              ),*/
              methodeChangeUi(),
              Container(
                height: 74.h,
                width: 1.sw,
                decoration: BoxDecoration(
                    color: const Color(0xFF192713),
                    border: Border(
                        top: BorderSide(
                            color: lightColorPalette.primarySwatch.shade600,
                            width: 1.h))),
                child: Row(
                  children: [
                    bottomRow(
                      title: AppTabConst.strAboutWWS,
                      icon: ImageResource.about,
                      iconDark: ImageResource.about,
                      check: AppTabConst.strAboutWWS,
                    ),
                    bottomRow(
                        title: AppTabConst.strWWSWork,
                        icon: ImageResource.work,
                        iconDark: ImageResource.work,
                        check: AppTabConst.strWWSWork),
                    bottomRow(
                        title: AppTabConst.strLawsRegulation,
                        icon: ImageResource.law,
                        iconDark: ImageResource.law,
                        check: AppTabConst.strLawsRegulation),
                    bottomRow(
                        title: AppTabConst.strProfile,
                        icon: ImageResource.profile_icon,
                        iconDark: ImageResource.profile_icon,
                        check: AppTabConst.strProfile),
                  ],
                ),
              )
            ],
          );
        }),
      ),
    );
  }

  bottomRow(
      {required String title,
      required String icon,
      required String iconDark,
      required String check}) {
    return Expanded(
      child: InkWell(
        onTap: () {
          if (check == AppTabConst.strAboutWWS) {
            controller.currentSelection.value = check;
          } else if (check == AppTabConst.strWWSWork) {
            controller.currentSelection.value = check;
          } else if (check == AppTabConst.strLawsRegulation) {
            controller.currentSelection.value = check;
          } else if (check == AppTabConst.strProfile) {
            controller.currentSelection.value = check;
            controller.getProfile();
          } else {
            controller.currentSelection.value = check;
          }
        },
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Opacity(
                opacity: check == controller.currentSelection.value ? 1 : 0,
                child: Container(
                  height: 2.h,
                  width: 33.w,
                  decoration: BoxDecoration(
                      color: lightColorPalette.primarySwatch.shade900,
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(2.r),
                          bottomRight: Radius.circular(2.r))),
                ).paddingOnly(bottom: 8.h),
              ),
              Obx(() => Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AssetWidget(
                        color: check == controller.currentSelection.value
                            ? lightColorPalette.primarySwatch.shade600
                            : lightColorPalette.whiteColorPrimary.shade900,
                        asset: Asset(
                            type: AssetType.png,
                            path: check == controller.currentSelection.value
                                ? iconDark
                                : icon),
                      ).paddingOnly(bottom: 6.h),
                    ],
                  )),
              AppTextWidget(
                  text: title,
                  style: Theme.of(Get.context!).textTheme.bodyLarge!.copyWith(
                      color: title == controller.currentSelection.value
                          ? lightColorPalette.primarySwatch.shade900
                          : lightColorPalette.whiteColorPrimary.shade900,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: CommonStrings.sfProFont))
            ],
          ),
        ),
      ),
    );
  }

  methodeChangeUi() {
    var connectionStatus = controller.networkController.connectionStatus.value;

    if (controller.currentSelection.value == AppTabConst.strAboutWWS) {
      return const HomeScreenContainer();
    } else if (controller.currentSelection.value == AppTabConst.strWWSWork) {
      if (connectionStatus == 0) return const NoInternetConnectionScreen();
      return WWSWorkScreenContainer();
    } else if (controller.currentSelection.value ==
        AppTabConst.strLawsRegulation) {
      if (connectionStatus == 0) return const NoInternetConnectionScreen();
      return const LawRegulationScreenContainer();
    } else if (controller.currentSelection.value == AppTabConst.strProfile) {
      if (connectionStatus == 0) return const NoInternetConnectionScreen();
      return const ProfileScreenScreen();
    } else {
      if (connectionStatus == 0) return const NoInternetConnectionScreen();
      return const HomeScreenContainer();
    }
  }
}

Future<bool?> showExitDialog(BuildContext context) async {
  return showDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return SizedBox(
        // height: 174.h,
        width: 325,
        child: AlertDialog(
          backgroundColor: const Color(0xff24314C),
          insetPadding: const EdgeInsets.only(left: 15, right: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Align(
                  alignment: Alignment.topRight,
                  child: Image.asset(
                    "assets/images/png/kyc_icons/close.png",
                    height: 15,
                    width: 15,
                  ),
                ),
              ),
              const Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: EdgeInsets.only(top: 5),
                  child: Text(
                    "Exit",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              Align(
                alignment: Alignment.topLeft,
                child: RichText(
                  text: const TextSpan(
                    text: "Are you sure you want to exit from",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    children: [
                      TextSpan(
                        text: "Wildlife Welfare society",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xffDBC7A6),
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
              const SizedBox(height: 35),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      // Get.back();
                      Navigator.pop(context, false);
                    },
                    child: Container(
                      height: 36,
                      width: 138.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white),
                      child: const Text(
                        "",
                        style: TextStyle(
                          color: Colors.lightBlue,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.pop(context, true);
                    },
                    child: Container(
                      height: 36,
                      width: 138.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xffDBC7A6)),
                      child: const Text(
                        "Yes, exit",
                        style: TextStyle(
                          color: Color(0xff223250),
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}
