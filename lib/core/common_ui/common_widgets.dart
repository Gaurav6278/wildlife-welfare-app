// Animated container widget

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 import 'package:get/get.dart';

import '../app/theme/app_color_palette.dart';
import '../utils/image_resources.dart';
import '../utils/string_constants.dart';
import 'app_text_view.dart';
import 'asset.dart';
import 'commonStrings.dart';
import 'common_image_widget.dart';
import 'customIconButton.dart';

Stack carosuelSlider({required String image}) {
  return Stack(
    fit: StackFit.expand,
    alignment: Alignment.topLeft,
    children: [
      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.w),
        ),
        margin: const EdgeInsets.only(left: 5, right: 5),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.w),
          child: AssetWidget(
            height: 236.h,
            width: 1.sw,
            placeHolder: ImageResource.noImagePlaceholder,
            boxFit: BoxFit.fill,
            asset: Asset(type: AssetType.network, path: image),
          ),
        ),
      ),
      Container(
        margin: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(16.w)),
/*child: AssetWidget(
          asset: Asset(
              type: AssetType.png,
              path: ImageResource.faded_border),
          height: 210.h,
          width: double.infinity,
          boxFit: BoxFit.fill,

        ),*/
      ),
    ],
  );
}

Widget somethingWentWrongWidget({required String text, required String image}) {
  return SizedBox(
    width: Get.width,
    height: Get.height / 1.5,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        image != ""
            ? Image.asset(
                image,
                height: 200.h,
              ).paddingOnly(bottom: 40.h)
            : const SizedBox(),
        Text(
          text,
          style: lightTextTheme.displaySmall?.copyWith(
              fontSize: 14.sp, color: lightColorPalette.additionalSwatch1.shade800),
          textAlign: TextAlign.center,
        )
      ],
    ),
  );
}

/*
htmlRenderWidget({required String title}) {
  return Container(
    margin: EdgeInsets.only(top: 5.h),
    alignment: Alignment.topLeft,
    child: HtmlWidget(enableCaching: true,
      title,
      textStyle: Theme.of(Get.context!).textTheme.bodyLarge!.copyWith(
          fontSize: 12.sp,
          color: lightColorPalette.primarySwatch.shade800,
          fontWeight: FontWeight.w400,
          fontFamily: CommonStrings.sfProFont),
    ),
  );
}

htmlRenderWidgetShowMoreLess({required String title}) {
  return Container(
    margin: EdgeInsets.only(top: 5.h),
    alignment: Alignment.topLeft,
    child: ReadMoreText(
      stripHtmlIfNeeded(title),
      trimLines: 2,
      colorClickableText: Colors.pink,
      trimMode: TrimMode.Line,
      trimCollapsedText: 'Show more',
      trimExpandedText: 'Show less',
      moreStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
    ),
  );
}
*/

String stripHtmlIfNeeded(String text) {
// The regular expression is simplified for an HTML tag (opening or
// closing) or an HTML escape. We might want to skip over such expressions
// when estimating the text directionality.
  return text.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), ' ');
}

/*Widget refundWidget({required int isRefund, required RefundedBy refundedBy}) {
  var note = refundedBy.description ?? "";

  return isRefund == 1
      ? Container(
          width: 1.sw,
          padding:
              EdgeInsets.only(top: 15.h, bottom: 15.h, left: 15.w, right: 15.w),
          decoration: BoxDecoration(
              color: lightColorPalette.whiteColorPrimary.shade900,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                  width: 1, color: lightColorPalette.primarySwatch.shade600)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextWidget(
                text: StringConstants.strRefundCompleted,
                style: Theme.of(Get.context!).textTheme.bodyLarge!.copyWith(
                    fontSize: 12.sp,
                    color: lightColorPalette.saveToCartColor,
                    fontWeight: FontWeight.w400,
                    fontFamily: CommonStrings.sfProFont),
                textAlign: TextAlign.start,
              ),
              SizedBox(
                height: 3.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text.rich(TextSpan(
                        text:
                            '${AppCurrency.currency}${refundedBy.refundAmount ?? 0.0} ',
                        style: Theme.of(Get.context!)
                            .textTheme
                            .bodyLarge!
                            .copyWith(
                                fontSize: 14.sp,
                                color: lightColorPalette.primarySwatch.shade800,
                                fontWeight: FontWeight.w700,
                                fontFamily: CommonStrings.sfProFont),
                        children: <InlineSpan>[
                          TextSpan(
                            text: StringConstants.strRefundedMsgDesc,
                            style: Theme.of(Get.context!)
                                .textTheme
                                .bodyLarge!
                                .copyWith(
                                    fontSize: 12.sp,
                                    color: lightColorPalette
                                        .primarySwatch.shade800,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: CommonStrings.sfProFont),
                          )
                        ])),
                  ),
                ],
              ),
              if (note != "")
                Container(
                  padding: EdgeInsets.only(top: 3.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text.rich(TextSpan(
                            text: '${StringConstants.strReason} : ',
                            style: Theme.of(Get.context!)
                                .textTheme
                                .bodyLarge!
                                .copyWith(
                                    fontSize: 14.sp,
                                    color: lightColorPalette
                                        .primarySwatch.shade800,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: CommonStrings.sfProFont),
                            children: <InlineSpan>[
                              TextSpan(
                                text: note,
                                style: Theme.of(Get.context!)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        fontSize: 12.sp,
                                        color: lightColorPalette
                                            .primarySwatch.shade800,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: CommonStrings.sfProFont),
                              )
                            ])),
                      ),
                    ],
                  ),
                )
            ],
          ),
        ).paddingOnly(top: 15.h, bottom: 5.h)
      : Container();
}*/

Widget bookingMsgCountWidget(
    {required int count,
    required Color textColor,
    required Color backgroundColor}) {
  return Container(
    width: 17.w,
    height: 17.w,
    padding: EdgeInsets.only(bottom: 2.h),
    alignment: Alignment.center,
    decoration: BoxDecoration(shape: BoxShape.circle, color: backgroundColor),
    child: AppTextWidget(
      text: count <= 99 ? "$count" : "99+",
      style: Theme.of(Get.context!).textTheme.bodyLarge!.copyWith(
          color: textColor,
          fontSize: count <= 99 ? 10.sp : 7.sp,
          fontWeight: FontWeight.w700,
          fontFamily: CommonStrings.sfProFont),
    ),
  );
}

receiptOverlayView({required Function() onPress}) {
  return Positioned(
    right: 23.w,
    top: 75.h,
    child: Wrap(
      children: [
        GestureDetector(
          onTap: () {
            onPress();
          },
          child: AbsorbPointer(
            absorbing: true,
            child: Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              decoration: BoxDecoration(
                  border: Border.all(
                    color: lightColorPalette.whiteColorPrimary.shade900,
                  ),
                  color: lightColorPalette.whiteColorPrimary.shade900,
                  borderRadius: BorderRadius.circular(10.r)),
              child: Align(
                alignment: Alignment.center,
                child: CustomIconButton(
                  padding: EdgeInsets.only(
                      right: 0.w, left: 0.w, top: 0.h, bottom: 0.h),
                  icon: Text(
                    StringConstants.strViewReceipt,
                    style: Theme.of(Get.context!)
                        .textTheme
                        .displayLarge!
                        .copyWith(
                            color: lightColorPalette.overlayReceiptTextColor,
                            fontSize: 14.sp,
                            letterSpacing: -0.400,
                            fontWeight: FontWeight.w600,
                            fontFamily: CommonStrings.sfProFont),
                  ),
                  onPressed: () {},
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

titleArrowWidget({required String title, required int msgCount}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    mainAxisSize: MainAxisSize.max,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: AppTextWidget(
          maxLines: 2,
          text: title,
          style: Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
              fontSize: 14.sp,
              color: lightColorPalette.primarySwatch.shade900,
              fontWeight: FontWeight.w600,
              fontFamily: CommonStrings.sfProFont),
          textAlign: TextAlign.start,
        ).paddingOnly(bottom: 5.h, top: 1.h),
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (msgCount != 0)
            bookingMsgCountWidget(
                    count: msgCount,
                    backgroundColor: lightColorPalette.secondarySwatch.shade900,
                    textColor: Colors.white)
                .paddingOnly(left: 5.w, bottom: 0.h, right: 5.w),
          Container(
            height: 17.5.h,
            width: 17.5.w,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: lightColorPalette.primarySwatch.shade800),
            child: Center(
              child: Icon(
                Icons.arrow_forward_rounded,
                color: lightColorPalette.whiteColorPrimary.shade900,
                size: 12.h,
              ),
            ),
          ),
        ],
      ).paddingOnly(top: 3.h)
    ],
  );
}
