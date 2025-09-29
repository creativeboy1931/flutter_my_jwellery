import 'package:flutter/material.dart';
import 'package:my_jwellery/controller/cart_controller.dart';
import 'package:my_jwellery/core/widgets/price_text.dart';
import 'package:my_jwellery/core/widgets/product/qunatity_stepper.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class CartItemTile extends StatelessWidget {
  final CartItemModel item;

  const CartItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Checkbox(
          value: item.selected,
          onChanged: (value) {
            item.selected = value ?? false;
          },
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(item.image, height: 60, width: 60),
        ),
        SizedBox(width: MySizes.spaceBtwItems),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.title, style: theme.textTheme.titleMedium),
              PriceText(item.price, style: theme.textTheme.bodyLarge),
              // Text(
              //   ,
              //   style: Theme.of(context).textTheme.bodySmall,
              // ),
            ],
          ),
        ),
        QuantityStepper(
          quantity: item.quantity,
          onIncrement: () => item.quantity++,
          onDecrement: () => item.quantity--,
        ),
      ],
    );
  }
}
