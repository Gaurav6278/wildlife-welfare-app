import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomIconButton extends StatelessWidget {
  final Widget icon;
  final double? iconSize;
  final EdgeInsetsGeometry? padding;
  final VoidCallback onPressed;

  const CustomIconButton(
      {Key? key,
      required this.icon,
      this.iconSize,
      required this.onPressed,
      this.padding})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: icon,
      padding: padding ?? EdgeInsets.all(8.r),
      iconSize: iconSize,
    );
  }
}
