import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'commonStrings.dart';

class CommonButtonWithIcon extends StatelessWidget {
  final Color bgColor;
  final String btnText;
  final double minWidth;
  final double minHeight;
  final double borderRadius;
  final VoidCallback onPress;
  final Color borderColor;
  final Color textColor;
  final bool borderDisable;
  final dynamic fontSize;
  final bool isDisabled;
  final FontWeight? fontWeight;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const CommonButtonWithIcon({
    Key? key,
    required this.bgColor,
    required this.btnText,
    required this.minWidth,
    required this.onPress,
    required this.minHeight,
    required this.borderRadius,
    required this.borderDisable,
    required this.borderColor,
    required this.textColor,
    this.prefixIcon,
    this.suffixIcon,
    this.isDisabled = false,
    this.fontSize,
    this.fontWeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ElevatedButton(
            onPressed: () {
              onPress();
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.only(left: 10.5.w, right: 10.5.w),
              shape: RoundedRectangleBorder(
                side: borderDisable == true
                    ? BorderSide.none
                    : BorderSide(
                        color: borderColor,
                        width: 1.0,
                        style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(borderRadius),
              ),
              backgroundColor: bgColor,
              elevation: 0,
              splashFactory: NoSplash.splashFactory,
              minimumSize: Size(minWidth, minHeight),
            ),
            child: Row(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: prefixIcon,
                ),
                 Expanded(
                  child: Text(
                    textAlign: TextAlign.start,
                    btnText,
                    maxLines: 2,
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                        color: textColor,
                        fontSize: fontSize ?? 16.sp,
                        fontWeight: fontWeight ?? FontWeight.w600,
                        fontFamily: CommonStrings.sfProFont),
                  ).paddingSymmetric(horizontal: 12.w),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: suffixIcon,
                ),
              ],
            )),
        if (isDisabled)
          Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.white.withOpacity(0.8),
            ),
          )
      ],
    );
  }
}
