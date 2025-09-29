import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class ProfileItemList extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const ProfileItemList({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = theme.iconTheme.color ?? theme.colorScheme.onSurface;
    final textColor =
        theme.textTheme.titleMedium?.color ?? theme.colorScheme.onSurface;
    // final tileBackground = theme.colorScheme.surface;
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(color: textColor),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: iconColor,
        size: MySizes.iconSm + 2.0,
      ),
      onTap: onTap,
    );
  }
}
