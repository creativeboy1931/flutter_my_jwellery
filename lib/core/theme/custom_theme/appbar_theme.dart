import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/app_color.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class MyAppbarTheme {
  static double iconSize = MySizes.iconMd;
  static double titleSize = MySizes.fontSizeLg;
  MyAppbarTheme._();

  static AppBarTheme lightAppbarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: AppColors.primaryLight,
    surfaceTintColor: AppColors.transparent,
    foregroundColor: AppColors.surfaceLight,
    iconTheme: IconThemeData(color: AppColors.white, size: iconSize),
    actionsIconTheme: IconThemeData(color: AppColors.white, size: iconSize),
    titleTextStyle: TextStyle(
      fontSize: titleSize,
      fontWeight: FontWeight.w600,
      color: AppColors.white,
    ),
  );

  static AppBarTheme darkAppbarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: AppColors.primaryDark,
    surfaceTintColor: AppColors.transparent,
    iconTheme: IconThemeData(color: AppColors.black, size: iconSize),
    actionsIconTheme: IconThemeData(color: AppColors.white, size: iconSize),
    titleTextStyle: TextStyle(
      fontSize: titleSize,
      fontWeight: FontWeight.w600,
      color: AppColors.white,
    ),
  );

  /*static const Color customColor = Color(0xFFDAA265);

  static AppBarTheme lightAppbarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: customColor,
    surfaceTintColor: AppColors.transparent,
    foregroundColor: Colors.red, //AppColors.white,
    iconTheme: IconThemeData(color: AppColors.white, size: iconSize),
    actionsIconTheme: IconThemeData(color: AppColors.black, size: iconSize),
    titleTextStyle: TextStyle(
      fontSize: titleSize,
      fontWeight: FontWeight.w600,
      color: Colors.black,
    ),
  );
  static AppBarTheme darkAppbarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: customColor,
    surfaceTintColor: AppColors.transparent,
    iconTheme: IconThemeData(color: AppColors.black, size: iconSize),
    actionsIconTheme: IconThemeData(color: AppColors.white, size: iconSize),
    titleTextStyle: TextStyle(
      fontSize: titleSize,
      fontWeight: FontWeight.w600,
      color: AppColors.white,
    ),
  );*/
}
