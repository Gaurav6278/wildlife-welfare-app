import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../utils/image_resources.dart';
import 'app_text_view.dart';
import 'asset.dart';
import 'commonStrings.dart';
import 'common_image_widget.dart';
import 'customIconButton.dart';

CommonHomeScreenHeaderWidget({
  required String header,
  bool iconVisible = true,
  Function()? onBackPress,
  required Color colorShape,
}) {
  return CustomPaint(
    painter: ShapesPainter(colorShape: colorShape),
    child: SizedBox(
      height: 88.h,
      child: Row(
        children: [
          Opacity(
            opacity: iconVisible == true ? 1 : 0,
            child: SizedBox(
              width: MediaQuery.of(Get.context!).size.width * 0.2,
              child: Align(
                alignment: Alignment.bottomLeft,
                child: CustomIconButton(
                  padding: EdgeInsets.only(left: 16.w),
                  icon: AssetWidget(
                    asset: Asset(
                      type: AssetType.svg,
                      path: ImageResource.back_arrow,
                    ),
                    color: Colors.black,
                  ),
                  onPressed: onBackPress ??
                      () {
                        Get.back();
                      },
                ),
              ).paddingOnly(),
            ),
          ),
          SizedBox(
            width: MediaQuery.of(Get.context!).size.width * 0.6,
            child: Center(
              child: AppTextWidget(
                text: header,
                style: Theme.of(Get.context!).textTheme.displayLarge!.copyWith(
                      color: Colors.black,
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: CommonStrings.sfProFont,
                    ),
                textAlign: TextAlign.center,
              ).paddingOnly(top: 35.h, bottom: 11.h),
            ),
          )
        ],
      ),
    ),
  );
}

const double _kCurveHeight = 35;

class ShapesPainter extends CustomPainter {
  final Color colorShape;

  ShapesPainter({required this.colorShape});

  @override
  void paint(Canvas canvas, Size size) {
    final p = Path();
    p.lineTo(0, size.height - _kCurveHeight);
    p.relativeQuadraticBezierTo(
        size.width / 2, 2 * _kCurveHeight, size.width, 0);
    p.lineTo(size.width, 0);
    p.close();

    canvas.drawPath(p, Paint()..color = colorShape);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
