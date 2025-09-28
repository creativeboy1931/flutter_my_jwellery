import 'package:flutter/material.dart';

class ProfileDivider extends StatelessWidget {
  final double height;
  final double thickness;
  final double indent;
  final double endIndent;
  final Color? color;

  const ProfileDivider({
    super.key,
    this.height = 25.0,
    this.thickness = 0.0,
    this.indent = 0.0,
    this.endIndent = 0.0,
    this.color, // Use Theme color if not specified
  });

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: height,
      thickness: thickness,
      indent: indent,
      endIndent: endIndent,
      color: color ?? Theme.of(context).dividerColor,
    );
  }
}
