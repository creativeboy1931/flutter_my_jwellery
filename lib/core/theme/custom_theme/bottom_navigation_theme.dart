import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_jwellery/core/constants/app_color.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class MyBottomNavBarTheme {
  MyBottomNavBarTheme._();
  static final double iconSize = MySizes.iconMd;
  static final double labelSize = MySizes.labelSizeMd;

  static BottomNavigationBarThemeData lightBottomNavigationBarTheme =
      BottomNavigationBarThemeData(
        backgroundColor: AppColors.surfaceLight,
        selectedItemColor: AppColors.accentLight, // Orange tone for selected
        unselectedItemColor: AppColors.dividerLight.withOpacity(0.7),
        selectedIconTheme: IconThemeData(
          size: iconSize + 2.0,
          color: AppColors.accentLight,
        ),
        unselectedIconTheme: IconThemeData(
          size: iconSize,
          color: AppColors.dividerLight.withValues(alpha: 0.7),
        ),
        showUnselectedLabels: true,
        showSelectedLabels: true,
        selectedLabelStyle: GoogleFonts.poppins(
          fontSize: MySizes.labelSizeSm,
          fontWeight: FontWeight.w600,
          color: AppColors.accentLight,
        ),
        unselectedLabelStyle: GoogleFonts.poppins(
          fontSize: MySizes.labelSizeSm,
          fontWeight: FontWeight.w400,
          color: AppColors.dividerLight.withValues(alpha: 0.7),
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      );

  static BottomNavigationBarThemeData darkBottomNavigationBarTheme =
      BottomNavigationBarThemeData(
        backgroundColor: AppColors.surfaceDark,
        selectedItemColor: AppColors.accentDark, // Orange tone for selected
        unselectedItemColor: AppColors.dividerDark.withValues(alpha: 0.7),
        selectedIconTheme: IconThemeData(
          size: iconSize + 2.0,
          color: AppColors.accentDark,
        ),
        unselectedIconTheme: IconThemeData(
          size: iconSize,
          color: AppColors.dividerDark.withValues(alpha: 0.7),
        ),
        showUnselectedLabels: true,
        showSelectedLabels: true,
        selectedLabelStyle: GoogleFonts.poppins(
          fontSize: MySizes.labelSizeSm,
          fontWeight: FontWeight.w600,
          color: AppColors.accentDark,
        ),
        unselectedLabelStyle: GoogleFonts.poppins(
          fontSize: MySizes.labelSizeSm,
          fontWeight: FontWeight.w400,
          color: AppColors.dividerDark.withValues(alpha: 0.7),
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      );
}

/*class MyBottomNavBarTheme {
  MyBottomNavBarTheme._();

  static BottomNavigationBarThemeData
  lightBottomNavigationBarTheme = BottomNavigationBarThemeData(
    backgroundColor: AppColors.lightMud,
    selectedItemColor: AppColors.earthBrown,
    unselectedItemColor: AppColors.copperGold,
    //selectedIconTheme: IconThemeData(size: 28, color: AppColors.soilBrown),
    //unselectedIconTheme: IconThemeData(size: 24, color: AppColors.soilBrown),
    showUnselectedLabels: true,
    showSelectedLabels: true,
    selectedLabelStyle: TextStyle(color: Colors.green),
    unselectedLabelStyle: TextStyle(color: Colors.grey),
    type: BottomNavigationBarType.fixed,
    elevation: 10,
  );

  static BottomNavigationBarThemeData
  darkBottomNavigationBarTheme = BottomNavigationBarThemeData(
    backgroundColor: AppColors.lightMud,
    selectedItemColor: AppColors.earthBrown,
    unselectedItemColor: AppColors.copperGold,
    //selectedIconTheme: IconThemeData(size: 28, color: AppColors.terracottaRed),
    //unselectedIconTheme: IconThemeData(size: 24, color: AppColors.grey),
    showUnselectedLabels: true,
    showSelectedLabels: true,
    type: BottomNavigationBarType.fixed,
    elevation: 10,
  );
}*/
