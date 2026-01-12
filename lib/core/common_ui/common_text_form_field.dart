import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../app/theme/app_color_palette.dart';
import 'commonStrings.dart';
import 'common_decoration.dart';

class CommonTextFieldWidget extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final FocusNode? node;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final Function(String)? onChange;
  final VoidCallback? onTab;
  final String? Function(String?)? validator;
  final bool? showColorBorder;
  final TextCapitalization? textCapitalization;
  final int? maxLength;
  final bool? onContinueBool;
  final Color? fillColor;
  final bool? enabled;
  final bool? readOnly;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final bool showPasswordError;
  final TextAlign textAlign;
  final InputDecoration? decoration;

  const CommonTextFieldWidget(
      {Key? key,
      this.controller,
      this.hintText,
      this.node,
      this.suffixIcon,
      required this.keyboardType,
      required this.textInputAction,
      this.showColorBorder,
      this.textCapitalization,
      this.enabled,
      this.maxLength,
      this.prefixIcon,
      this.validator,
      this.onContinueBool,
      this.onChange,
      this.onTab,
      required this.showPasswordError,
      this.readOnly = false,
      this.textAlign = TextAlign.left,
      this.decoration,
      this.fillColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: TextFormField(
        onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
        // defaults to *
        maxLines: 1,

        inputFormatters: [
          FilteringTextInputFormatter.deny(RegExp(
              r'(?:[\u2700-\u27bf]|(?:\ud83c[\udde6-\uddff]){2}|[\ud800-\udbff][\udc00-\udfff]|[\u0023-\u0039]\ufe0f?\u20e3|\u3299|\u3297|\u303d|\u3030|\u24c2|\ud83c[\udd70-\udd71]|\ud83c[\udd7e-\udd7f]|\ud83c\udd8e|\ud83c[\udd91-\udd9a]|\ud83c[\udde6-\uddff]|\ud83c[\ude01-\ude02]|\ud83c\ude1a|\ud83c\ude2f|\ud83c[\ude32-\ude3a]|\ud83c[\ude50-\ude51]|\u203c|\u2049|[\u25aa-\u25ab]|\u25b6|\u25c0|[\u25fb-\u25fe]|\u00a9|\u00ae|\u2122|\u2139|\ud83c\udc04|[\u2600-\u26FF]|\u2b05|\u2b06|\u2b07|\u2b1b|\u2b1c|\u2b50|\u2b55|\u231a|\u231b|\u2328|\u23cf|[\u23e9-\u23f3]|[\u23f8-\u23fa]|\ud83c\udccf|\u2934|\u2935|[\u2190-\u21ff])'))
        ],
        onTap: () {
          // isPasswordHintPopUpVisible
        },
        onChanged: onChange,
        textAlign: textAlign,
        controller: controller,
        focusNode: node,
        autocorrect: false,
        maxLength: maxLength,
        enableSuggestions: false,
        textCapitalization: textCapitalization ?? TextCapitalization.none,
        style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: lightColorPalette.whiteColorPrimary.shade900,
            fontWeight: FontWeight.w400,
            fontSize: 13.sp,
            fontFamily: CommonStrings.sfProFont),
        keyboardType: keyboardType,
        textInputAction: TextInputAction.done,
        decoration: InputDecoration(
            hintText: hintText,
            hintStyle: Theme.of(context).textTheme.displayLarge?.copyWith(
                color: lightColorPalette.whiteColorPrimary.shade900,
                fontWeight: FontWeight.w400,
                fontSize: 13.sp,
                fontFamily: CommonStrings.sfProFont),
            isDense: true,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            counterText: "",
            border: showPasswordError
                ? formFieldErrorDecoration(10.r)
                : formFieldAcceptDecoration(10.r),
            enabledBorder: showPasswordError
                ? formFieldErrorDecoration(10.r)
                : formFieldAcceptDecoration(10.r),
            disabledBorder: showPasswordError
                ? formFieldErrorDecoration(10.r)
                : formFieldAcceptDecoration(10.r),
            contentPadding:
                EdgeInsets.only(left: 12.w, top: 14.h, bottom: 14.h),
            fillColor: fillColor,
            filled: true,
            focusedBorder: showPasswordError
                ? formFieldErrorDecoration(10.r)
                : formFocusDecoration(10.r)),
      ),
    );
  }
}
