import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

import '../app/theme/app_color_palette.dart';
import 'commonStrings.dart';

class CustomPinInputTextField extends StatelessWidget {
  final TextEditingController pinController;
  final Function(String otp) onComplete;
  final FocusNode? focusNode;
  const CustomPinInputTextField({Key? key, this.focusNode,required this.pinController, required this.onComplete}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color fillColor = lightColorPalette.loginEditBackgroundColor;
    final defaultPinTheme = PinTheme(
      width: 50.h,
      height: 50.h,
      textStyle: Theme.of(context).textTheme.displayLarge!.copyWith(
          color: lightColorPalette.whiteColorPrimary.shade900,
          fontFamily: CommonStrings.sfProFont,
          fontSize: 22.sp),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: fillColor,
        border: Border.all(color: lightColorPalette.transparentColor),
      ),
    );

    final focusTheme = PinTheme(
      width: 50.h,
      height: 50.h,
      textStyle: Theme.of(context).textTheme.displayLarge!.copyWith(
          color: lightColorPalette.whiteColorPrimary.shade900,
          fontFamily: CommonStrings.sfProFont,
          fontSize: 22.sp),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: fillColor,
        border: Border.all(color: lightColorPalette.backgroundBorderColor),
      ),
    );
    return Align(
      alignment: Alignment.center,
      child: Pinput(
     //   separator: SizedBox(width: 22.w,),
        controller: pinController,
        androidSmsAutofillMethod:
        AndroidSmsAutofillMethod.smsUserConsentApi,
        listenForMultipleSmsOnAndroid: true,
        autofocus: true,
        readOnly: false,
        focusNode: focusNode,
        onSubmitted: (String otp) {
          print("onSubmit >> $otp");
        },
        showCursor: true,
        enableSuggestions: false,
        onTap: () {},
        enabled: true,
        length: 4,
        defaultPinTheme: defaultPinTheme,
        validator: (value) {
          return null;
        },

        onClipboardFound: (value) {
          debugPrint('onClipboardFound: $value');
        },
        hapticFeedbackType: HapticFeedbackType.lightImpact,
        mouseCursor: MouseCursor.defer,
        selectionControls: CupertinoTextSelectionControls(),
        onCompleted: (pin) {
          debugPrint('onCompleted: $pin');
          onComplete(pin);
        },
        onChanged: (value) {
          debugPrint('onChanged: $value');
        },

        focusedPinTheme: focusTheme,
        disabledPinTheme: defaultPinTheme,
        followingPinTheme: defaultPinTheme,
        submittedPinTheme: defaultPinTheme,
        errorPinTheme: defaultPinTheme,
      ),
    );
  }
}