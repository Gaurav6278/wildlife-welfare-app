
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../app/theme/app_color_palette.dart';
import 'commonStrings.dart';

showInputDecoration(
{required BuildContext context,required bool errorBool,required double radius,String? hintText,Widget? prefixIcon}
    ) {
  return InputDecoration(
    isDense: true,
    contentPadding: EdgeInsets.symmetric(
        vertical:  11.h,
        horizontal: 12.w),
    counterText: "",
      prefixIcon:prefixIcon,
    hintStyle:  Theme
        .of(context)
        .textTheme
        .bodyLarge!
        .copyWith(
        color: lightColorPalette.whiteColorPrimary
            .shade700,
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        fontFamily: CommonStrings.abFont),
    focusedBorder: errorBool==true?formFieldErrorDecoration(radius):formFieldAcceptDecoration(radius),
    border: errorBool==true?formFieldErrorDecoration(radius):formFieldAcceptDecoration(radius),
    enabledBorder: errorBool==true?formFieldErrorDecoration(radius):formFieldAcceptDecoration(radius),
    disabledBorder: errorBool==true?formFieldErrorDecoration(radius):formFieldAcceptDecoration(radius),
    focusedErrorBorder: errorBool==true?formFieldErrorDecoration(radius):formFieldAcceptDecoration(radius),
    fillColor: lightColorPalette.loginEditBackgroundColor,
    filled: true,
    hintText:hintText,
  );
}

formFieldAcceptDecoration(double r) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(r??30.r),
    borderSide: BorderSide(
        width: 1,
        style: BorderStyle.solid,
        color: lightColorPalette.backgroundBorderColor),
  );
}
formFieldErrorDecoration(double r) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(r??30.r),
    borderSide: BorderSide(
        width: 1,
        style: BorderStyle.solid,
        color: lightColorPalette.formFieldErrorColor),
  );
}

formFocusDecoration(double r) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(r??10.r),
    borderSide: BorderSide(
        width: 1,
        style: BorderStyle.solid,
        color: lightColorPalette.primarySwatch.shade800),
  );
}



