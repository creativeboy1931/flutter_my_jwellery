import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BackArrow extends StatelessWidget {
  const BackArrow({super.key});

  @override
  Widget build(BuildContext context) {
    final iconTheme = Theme.of(context).appBarTheme.iconTheme;
    // final iconTheme = appBarTheme.iconTheme;
    return IconButton(
      splashColor: Colors.transparent, // Remove ripple effect
      highlightColor: Colors.transparent, // Remove pressed color
      hoverColor: Colors.transparent, // Remove hover color (on web/desktop)
      padding: EdgeInsets.zero,
      // constraints: BoxConstraints(),
      icon: Icon(
        Icons.arrow_back,
        size: iconTheme?.size ?? 24.0, // fallback if null
        color: iconTheme?.color ?? Colors.white,
      ),
      onPressed: () {
        Get.back();
      },
    );
  }
}
