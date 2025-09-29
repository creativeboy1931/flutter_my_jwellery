import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:my_jwellery/controller/theme_controller.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class ThemeSwitchButton extends StatelessWidget {
  const ThemeSwitchButton({super.key});

  @override
  Widget build(BuildContext context) {
    // final isDark = Theme.of(context).brightness == Brightness.dark;

    final controller = Get.find<ThemeController>();

    return Obx(() {
      final isDark = controller.isDarkMode.value;

      return InkWell(
        borderRadius: BorderRadius.circular(30.r),
        onTap: controller.toggleTheme,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(
            isDark ? Icons.dark_mode : Icons.light_mode,
            color: isDark ? Colors.deepPurple : Colors.orange,
            size: MySizes.iconMd,
          ),
        ),

        // SizedBox(width: 8.w),
        // Text(
        //   isDark ? "Dark" : "Light",
        //   style: Theme.of(context).textTheme.labelLarge,
        // ),
      );
    });
  }
}
