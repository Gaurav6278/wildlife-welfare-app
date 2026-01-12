import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../app/theme/app_color_palette.dart';
import 'commonStrings.dart';

class CommonEmailTextFieldWidget extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? node;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final Function(String)? onChange;
  final InputDecoration decoration;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;
  final bool? showColorBorder;
  final String? initialValue;
  final bool? enabled;
  final bool? readOnly;
  final bool? isCenter;
  final int? maxLength;

  const CommonEmailTextFieldWidget(
      {Key? key,
      this.controller,
      this.node,
      this.initialValue,
      required this.keyboardType,
      required this.textInputAction,
      required this.decoration,
      this.showColorBorder,
      this.validator,
      this.onChange,
      this.enabled,
      this.maxLength,
      this.readOnly = false,
      this.onTap,
      this.isCenter = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside:  (event) => FocusManager.instance.primaryFocus?.unfocus(),
      initialValue: initialValue,
      maxLines: 1,
      autocorrect: false,
      enableSuggestions: false,
      onTap: () {},
      textAlign: TextAlign.start,
      controller: controller,
      focusNode: node,
      maxLength: maxLength,
      inputFormatters: [
        FilteringTextInputFormatter.allow(
          RegExp('[a-zA-Z0-9@._]'),
        ),
      ],
      onChanged: onChange,
      enabled: true,
      style: Theme.of(context).textTheme.displayMedium?.copyWith(
          color: lightColorPalette.whiteColorPrimary.shade900,
          fontWeight: FontWeight.w400,
          fontSize: 17.sp,
          fontFamily: CommonStrings.abFont),
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      decoration: decoration,
    );
  }
}
