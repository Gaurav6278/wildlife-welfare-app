import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wildlife_welfare/features/provider/notification_list_provider.dart';

import '../../core/app/theme/app_color_palette.dart';
import '../../core/common_ui/app_text_view.dart';
import '../../core/common_ui/asset.dart';
import '../../core/common_ui/commonStrings.dart';
import '../../core/common_ui/common_header.dart';
import '../../core/common_ui/common_image_widget.dart';
import '../../core/common_ui/common_widgets.dart';
import '../../core/common_ui/loading_card.dart';
import '../../core/network_utility/view/no_internet_connection_screen.dart';
import '../../core/utils/image_resources.dart';
import '../../core/utils/string_constants.dart';
import '../controller/notification_controller.dart';

class NotificationScreen extends GetView<NotificationController> {
  NotificationController notificationControllers = Get.put(
      NotificationController(
          notificationListProvider: NotificationListProvider()));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => Stack(
            children: [
              AssetWidget(
                asset: Asset(
                    type: AssetType.png, path: ImageResource.main_background),
                height: 1.sh,
                width: 1.sw,
                boxFit: BoxFit.fill,
              ),
              Column(
                children: [
                  CommonHomeScreenHeaderWidget(
                      header: StringConstants.strNotification,
                      colorShape: lightColorPalette.primarySwatch.shade900),
                  controller.networkController.connectionStatus.value == 0
                      ? const NoInternetConnectionScreen()
                      : Expanded(
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              child: Column(children: [
                                AssetWidget(
                                  asset: Asset(
                                      type: AssetType.png,
                                      path: ImageResource.app_logo_color),
                                  height: 100.h,
                                  width: 164.w,
                                ),
                                Expanded(child: _notificationListWidget()),
                              ]),
                            ),
                          ),
                        ),
                  Obx(() => Visibility(
                      visible: controller.loadMore.value == true,
                      child: const CircularProgressIndicator()))
                ],
              ),
            ],
          )),
    );
  }

  _notificationListWidget() {
    return (controller.showLoader.value)
        ? loadCardListShimmer(controller.showLoader.value)
        : (controller.notificationList.isNotEmpty)
            ? RefreshIndicator(
                triggerMode: RefreshIndicatorTriggerMode.anywhere,
                onRefresh: () async {
                  controller.onRefresh();
                },
                child: ListView.builder(
                    padding: EdgeInsets.only(top: 13.h),
                    controller: controller.listController,
                    itemCount: controller.notificationList.length,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return notificationItemList(index: index);
                    }),
              )
            : RefreshIndicator(
                triggerMode: RefreshIndicatorTriggerMode.anywhere,
                onRefresh: () async {
                  controller.onRefresh();
                },
                child: ListView(
                  children: [
                    Align(
                        alignment: Alignment.center,
                        child: somethingWentWrongWidget(
                            text: StringConstants.noNotificationYet.tr,
                            image: ImageResource.no_booking_found)),
                  ],
                ),
              );
  }

  Widget notificationItemList({required int index}) {
    var notificationListItem = controller.notificationList[index];
    return Container(
      width: 1.sw,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: lightColorPalette.whiteColorPrimary.shade900,
          boxShadow: [
            BoxShadow(
                offset: const Offset(0, 0),
                color: lightColorPalette.primarySwatch.shade600,
                spreadRadius: 0.3,
                blurRadius: 7)
          ],
          border: Border.all(
              color: lightColorPalette.primarySwatch.shade600, width: 0.3)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 8.h),
          Container(
            height: 66.h,
            width: 1.sw,
            decoration: BoxDecoration(
                color: lightColorPalette.whiteColorPrimary.shade900,
                borderRadius: BorderRadius.circular(12.r)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 10.w,
                ),
                AssetWidget(
                    asset: Asset(
                        path: ImageResource.roundCheck, type: AssetType.png)),
                SizedBox(
                  width: 7.w,
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: 12.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppTextWidget(
                          text: notificationListItem.notificationTitle ?? "",
                          style: Theme.of(Get.context!)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  fontSize: 14.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: CommonStrings.sfProFont),
                          textAlign: TextAlign.start,
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        AppTextWidget(
                          text: notificationListItem.notificationMessage ?? "",
                          style: Theme.of(Get.context!)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: CommonStrings.sfProFont),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 8.h),
        ],
      ),
    ).paddingOnly(top: 12);
  }
}
