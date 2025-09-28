import 'package:flutter/material.dart';
import 'package:my_jwellery/controller/cart_controller.dart';
import 'package:my_jwellery/core/widgets/product/qunatity_stepper.dart';

class CartItemTile extends StatelessWidget {
  final CartItemModel item;

  const CartItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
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
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.title, style: Theme.of(context).textTheme.titleMedium),
              Text(
                '\$${item.price.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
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
