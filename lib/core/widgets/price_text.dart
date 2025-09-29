import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/string_constent.dart';

class PriceText extends StatelessWidget {
  final double price;
  final TextStyle? style;
  const PriceText(this.price, {super.key, this.style});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      '${StringConstent.currency}${price.toStringAsFixed(2)}',
      style: style ?? theme.textTheme.titleMedium,
    );
  }
}
