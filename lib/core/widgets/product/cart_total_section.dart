import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

import 'package:my_jwellery/controller/cart_controller.dart';
import 'package:my_jwellery/core/constants/string_constent.dart';
import 'package:my_jwellery/core/widgets/price_text.dart';

class CartTotalSection extends StatelessWidget {
  const CartTotalSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CartController>();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(
            () => Row(
              children: [
                Text(
                  '${StringConstent.total} :',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                PriceText(controller.totalPrice),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () => print("Checkout Pressed"),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MySizes.paddingMarginMd + 4.0,
                // vertical: MySizes.paddingMarginSm,
              ),
              child: const Text("Checkout"),
            ),
          ),
        ],
      ),
    );
  }
}
