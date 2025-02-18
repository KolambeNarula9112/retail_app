import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';

class CustomTheme {
  static ThemeData lightMode = ThemeData(
    scaffoldBackgroundColor: CustomColors.backgroundColor,
    colorScheme: const ColorScheme.light(
      primary: CustomColors.black,
      secondary: CustomColors.black,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'SoleSerif',
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: CustomColors.black,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'SoleSerif',
        fontSize: 26,
        fontWeight: FontWeight.w900,
        color: CustomColors.black,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'SoleSerif',
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: CustomColors.black,
      ),
      displayLarge: TextStyle(
        fontFamily: 'AcariSans',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: CustomColors.black,
      ),
      titleMedium: TextStyle(
        fontFamily: 'AcariSans',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: CustomColors.black,
      ),
      displayMedium: TextStyle(
        fontFamily: 'AcariSans',
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: CustomColors.black,
      ),
      displaySmall: TextStyle(
        fontFamily: 'AcariSans',
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: CustomColors.black,
      ),
      labelSmall: TextStyle(
        fontFamily: 'AcariSans',
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: CustomColors.black,
      ),
      bodySmall: TextStyle(
        fontFamily: 'AcariSans',
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: CustomColors.black,
      ),
      titleSmall: TextStyle(
        fontFamily: 'AcariSans',
        fontSize: 8,
        fontWeight: FontWeight.normal,
        color: CustomColors.black,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      helperStyle: const TextStyle(color: CustomColors.black, fontFamily: 'AcariSans'),
      hintStyle: const TextStyle(color: CustomColors.black, fontFamily: 'AcariSans'),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(color: CustomColors.black),
      ),
      labelStyle: const TextStyle(color: CustomColors.black, fontFamily: 'AcariSans'),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(color: CustomColors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(color: CustomColors.grey),
      ),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      color: CustomColors.backgroundColor,
    ),
  );
}
