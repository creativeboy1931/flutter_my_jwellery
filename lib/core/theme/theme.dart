import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/app_color.dart';
import 'package:my_jwellery/core/theme/custom_theme/appbar_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/bottom_navigation_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/bottom_sheet_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/checkbox_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/chip_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/elevated_button_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/iconbutton_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/outlined_button_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/text_field_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/text_theme.dart';
import 'package:my_jwellery/core/theme/custom_theme/banner_circle_indicator_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class MyAppTheme {
  MyAppTheme._();

  //new collorscheme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Color(0xFF8D6E63),
    colorScheme: ColorScheme.light(
      primary: Color(0xFF8D6E63),
      secondary: Color(0xFF6D4C41),
      onSurface: Color(0xFFF8F4EC),
      surface: Colors.white,
      error: Color(0xFFD32F2F),
    ),
    scaffoldBackgroundColor: Color(0xFFF8F4EC),
    textTheme: GoogleFonts.poppinsTextTheme().merge(MyTextTheme.lightTextTheme),
    appBarTheme: MyAppbarTheme.lightAppbarTheme,
    checkboxTheme: MyCheckboxTheme.lightCheckboxTheme,
    chipTheme: MyChipTheme.lightChipTheme,
    bottomSheetTheme: MyBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: MyElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: MyOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: MyTextFormFieldTheme.lightInputDecorationTheme,
    bottomNavigationBarTheme: MyBottomNavBarTheme.lightBottomNavigationBarTheme,
    progressIndicatorTheme: MyBannerCircleIndicatorTheme.light,
    dividerColor: Color(0xFFBCAAA4),
    iconTheme: IconThemeData(color: AppColors.secondaryLight, size: 24.0),
    iconButtonTheme: MyIconButtonTheme.lightIconButtonTheme,
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    primaryColor: Color(0xFFBCAAA4),
    scaffoldBackgroundColor: Color(0xFF121212),
    colorScheme: ColorScheme.dark(
      primary: Color(0xFFBCAAA4),
      secondary: Color(0xFF8D6E63),
      onSurface: Color(0xFF121212),
      surface: Color(0xFF1E1E1E),
      error: Color(0xFFEF5350),
    ),
    textTheme: GoogleFonts.poppinsTextTheme().merge(MyTextTheme.darkTextTheme),
    appBarTheme: MyAppbarTheme.darkAppbarTheme,
    chipTheme: MyChipTheme.darkChipTheme,
    checkboxTheme: MyCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: MyBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: MyElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: MyOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: MyTextFormFieldTheme.darkInputDecorationTheme,
    bottomNavigationBarTheme: MyBottomNavBarTheme.darkBottomNavigationBarTheme,
    progressIndicatorTheme: MyBannerCircleIndicatorTheme.light,
    dividerColor: Color(0xFF4E342E),
    iconTheme: IconThemeData(color: AppColors.primaryDark, size: 24.0),
    iconButtonTheme: MyIconButtonTheme.darkIconButtonTheme,
  );

  /* static ThemeData lightTheme = ThemeData(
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
    scaffoldBackgroundColor: Color(0xFF4B4376), // Color(0xFFEBD29D),
    appBarTheme: MyAppbarTheme.darkAppbarTheme,
    checkboxTheme: MyCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: MyBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: MyElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: MyOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: MyTextFormFieldTheme.darkInputDecorationTheme,
    bottomNavigationBarTheme: MyBottomNavBarTheme.darkBottomNavigationBarTheme,
    progressIndicatorTheme: MyBannerCircleIndicatorTheme.light,
    dividerColor: Colors.brown.shade200,
  );*/
}
