import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  // Observable boolean to track dark mode
  final isDarkMode = false.obs;

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;

    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void initializeTheme(Brightness platformBrightness) {
    isDarkMode.value = platformBrightness == Brightness.dark;
    print("Initialized theme: ${isDarkMode.value ? "Dark" : "Light"}");
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }
}
