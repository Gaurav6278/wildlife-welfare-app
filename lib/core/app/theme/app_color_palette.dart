import 'package:flutter/material.dart';

class AppColorPalette {
  final MaterialColor primarySwatch;
  final MaterialColor secondarySwatch;
  final MaterialColor additionalSwatch1;
  final MaterialColor whiteColorPrimary;
  final Color transparentColor;
  final Color backgroundColor;
  final Color backgroundBorderColor;
  final Color loginEditBackgroundColor;
  final Color chatSendMessageBackColor;
  final Color overlayReceiptTextColor;
  final Color blackColor;
  final Color formFieldErrorColor;

  const AppColorPalette({
    required this.primarySwatch,
    required this.secondarySwatch,
    required this.additionalSwatch1,
    required this.whiteColorPrimary,
    required this.transparentColor,
    required this.backgroundColor,
    required this.backgroundBorderColor,
    required this.loginEditBackgroundColor,
    required this.chatSendMessageBackColor,
    required this.overlayReceiptTextColor,
    required this.blackColor,
    required this.formFieldErrorColor,
  });
}

const AppColorPalette lightColorPalette = AppColorPalette(
  primarySwatch: MaterialColor(800, {
    900: Color(0xffeaf18b),
    800: Color(0xFFECF38D),
    700: Color(0xFFEEF58F),
    600: Color(0xFFF0F791),
    500: Color(0xfff2f993),
    400: Color(0xfff4fb95),
    300: Color(0xFFF6FD97),
    200: Color(0xffEDEDF1),
  }),
  secondarySwatch: MaterialColor(600, {
    900: Color(0xFFBAD600),
    800: Color(0xFFBCD802),
    700: Color(0xFFBEDA04),
    600: Color(0xffc0dc06),
  }),
  additionalSwatch1: MaterialColor(800, {
    800: Color(0xFF006732),
    700: Color(0xFF026934),
    600: Color(0xFF046B36),
    500: Color(0xFF066D38),
  }),
  whiteColorPrimary: MaterialColor(900, {
    900: Color(0xFFFFFFFF),
    800: Color(0xFFFAFAFA),
    700: Color(0xFFF5F5F5),
    600: Color(0xFFF9F9F9),
  }),
  transparentColor: Colors.transparent,
  backgroundColor: Color(0x40D9D9D9),
  backgroundBorderColor: Color(0x54000000),
  blackColor: Color(0xFF000000),
  loginEditBackgroundColor: Color(0xCC006732),
  chatSendMessageBackColor: Color(0xFFE9F0F3),
  overlayReceiptTextColor: Color(0xFF05143F),
  formFieldErrorColor: Color(0xFFEC1920),

);
const TextTheme lightTextTheme = TextTheme(
  ///Mobile/Header1
  displayLarge: TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: Color(0xFFFFFFFF),
  ),

  ///Mobile/Header2
  displayMedium: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: Color(0xFFFFFFFF),
  ),

  ///Mobile/Header3
  displaySmall: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: Color(0xFFFFFFFF),
  ),

  ///Mobile/Header4
  headlineMedium: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.3,
    color: Color(0xFFFFFFFF),
  ),

  ///Mobile/Text Body
  bodyLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: Color(0xFFFFFFFF),
  ),

  ///Mobile/Additional
  bodyMedium: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.3,
    color: Color(0xFFFFFFFF),
  ),

  ///Mobile/Additional2
  titleMedium: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.3,
    color: Color(0xFFFFFFFF),
  ),

  ///Desktop/Additional
  titleSmall: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.3,
    color: Color(0xFFFFFFFF),
  ),
  labelMedium: TextStyle(
    color: Color(0xffA5ADC0),
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 1.2,
  ),
);
