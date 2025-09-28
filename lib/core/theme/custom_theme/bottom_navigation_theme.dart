import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/app_color.dart';

class MyBottomNavBarTheme {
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
}
