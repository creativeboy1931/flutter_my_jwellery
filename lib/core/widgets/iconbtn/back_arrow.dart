import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BackArrow extends StatelessWidget {
  const BackArrow({super.key});

  @override
  Widget build(BuildContext context) {
    final iconTheme = Theme.of(context).appBarTheme.iconTheme;
    return InkWell(
      onTap: () => Get.back(),
      borderRadius: BorderRadius.circular(50), // optional ripple shape
      splashColor: Colors.transparent, // remove ripple effect
      highlightColor: Colors.transparent, // remove tap highlight
      hoverColor: Colors.transparent, // remove hover color (desktop/web)
      child: Padding(
        padding: EdgeInsets.all(8.0), // optional padding
        child: Icon(
          Icons.arrow_back,
          size: iconTheme?.size ?? 24.0,
          color: iconTheme?.color ?? Colors.white,
        ),
      ),
    );

    /*return IconButton(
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
    );*/
  }
}
