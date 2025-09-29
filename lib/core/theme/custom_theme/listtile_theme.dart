import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/app_color.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class MyListTileTheme {
  MyListTileTheme._();

  static ListTileThemeData light = ListTileThemeData(
    tileColor: AppColors.surfaceLight,
    iconColor: AppColors.secondaryLight,
    textColor: AppColors.secondaryLight,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(MySizes.borderRadiusXMd),
    ),
  );

  static ListTileThemeData dark = ListTileThemeData(
    tileColor: AppColors.surfaceDark,
    iconColor: AppColors.primaryDark,
    textColor: AppColors.primaryDark,

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(MySizes.borderRadiusXMd),
    ),
  );
}
