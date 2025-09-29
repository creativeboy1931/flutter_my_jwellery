import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class CustomIconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final double? size;
  const CustomIconBtn(this.icon, {super.key, this.size, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final iconTheme = Theme.of(context).iconTheme;
    return IconButton(
      splashColor: Colors.transparent, // Remove ripple effect
      highlightColor: Colors.transparent, // Remove pressed color
      hoverColor: Colors.transparent, // Remove hover color (on web/desktop)
      padding: EdgeInsets.zero,
      // constraints: BoxConstraints(),
      icon: Icon(
        icon,
        size: size ?? MySizes.iconMd, // fallback if null
        color: iconTheme?.color ?? Colors.white,
      ),
      onPressed: onPressed,
    );
  }
}
