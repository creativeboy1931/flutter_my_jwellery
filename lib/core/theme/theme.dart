import 'package:flutter/material.dart';
import 'package:my_jwellery/core/theme/custom_theme/appbar_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/bottom_navigation_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/bottom_sheet_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/checkbox_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/chip_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/elevated_button_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/outlined_button_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/text_field_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/text_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/banner_circle_indicator_theme.dart';

class MyAppTheme {
  MyAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Colors.brown,
    colorScheme: ColorScheme.fromSwatch(
      primarySwatch: Colors.brown,
      brightness: Brightness.light,
    ).copyWith(secondary: Colors.brown.shade700),
    textTheme: MyTextTheme.lightTextTheme,
    chipTheme: MyChipTheme.lightChipTheme,
    scaffoldBackgroundColor: Color(0xFFEBD29D),
    appBarTheme: MyAppbarTheme.lightAppbarTheme,
    checkboxTheme: MyCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: MyBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: MyElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: MyOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: MyTextFormFieldTheme.lightInputDecorationTheme,
    bottomNavigationBarTheme: MyBottomNavBarTheme.lightBottomNavigationBarTheme,
    progressIndicatorTheme: MyBannerCircleIndicatorTheme.light,
    dividerColor: Colors.brown.shade200,
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    primaryColor: Colors.brown,
    colorScheme: ColorScheme.fromSwatch(
      primarySwatch: Colors.brown,
      brightness: Brightness.dark,
    ).copyWith(secondary: Colors.brown.shade700),
    textTheme: MyTextTheme.darkTextTheme,
    chipTheme: MyChipTheme.darkChipTheme,
    scaffoldBackgroundColor: Color(0xFFEBD29D),
    appBarTheme: MyAppbarTheme.darkAppbarTheme,
    checkboxTheme: MyCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: MyBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: MyElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: MyOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: MyTextFormFieldTheme.darkInputDecorationTheme,
    bottomNavigationBarTheme: MyBottomNavBarTheme.darkBottomNavigationBarTheme,
    progressIndicatorTheme: MyBannerCircleIndicatorTheme.light,
    dividerColor: Colors.brown.shade200,
  );
}
