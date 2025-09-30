import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:my_jwellery/controller/cart_controller.dart';
import 'package:my_jwellery/core/widgets/price_text.dart';
import 'package:my_jwellery/core/widgets/product/qunatity_stepper.dart';
import 'package:my_jwellery/core/constants/sizes.dart';
import 'package:my_jwellery/data/model/cart_item_model.dart';
import 'package:my_jwellery/features/product_details/widgets/product_image.dart';

class CartItemTile extends StatelessWidget {
  final CartItemModel item;
  final VoidCallback? onDelete;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  const CartItemTile({
    super.key,
    required this.item,
    this.onDelete,
    this.onIncrement,
    this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //Delete Icon
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: onDelete,
          ),

          //Product Image
          ProductImage(
            image: item.image,
            isAsset: true,
            borderRadius: BorderRadius.circular(8),
            height: 60,
            width: 60,
          ),

          const SizedBox(width: 12),

          //Title, Price
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: theme.textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                PriceText(item.price, style: theme.textTheme.bodyLarge),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Quantity Stepper
          QuantityStepper(
            quantity: item.quantity,
            onIncrement: () => item.quantity++,
            onDecrement: () => item.quantity--,
          ),

          const SizedBox(width: 8),
        ],
      ),
    );
    /*return Row(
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
    );*/
  }
}
