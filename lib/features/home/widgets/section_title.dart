import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.symmetric(vertical: MySizes.paddingMarginSm),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: MySizes.paddingMarginMd),
        // margin: EdgeInsets.only(bottom: MySizes.paddingMarginSm),
        child: Text(title, style: theme.textTheme.titleLarge),
      ),
    );
  }
}
