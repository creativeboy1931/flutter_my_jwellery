import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_jwellery/controller/cart_controller.dart';
import 'package:my_jwellery/core/constants/string_constent.dart';
import 'package:my_jwellery/core/widgets/appbar/simple_appbar_centre_title.dart';
import 'package:my_jwellery/core/widgets/price_text.dart';
import 'package:my_jwellery/core/widgets/product/qunatity_stepper.dart';
import 'package:my_jwellery/data/model/cart_item_model.dart';
import 'package:my_jwellery/data/model/product_model.dart';
import 'package:my_jwellery/features/product_details/widgets/add_to_card_btn.dart';
import 'package:my_jwellery/features/product_details/widgets/product_image.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final controller = Get.find<ProductController>();
    final ProductModel product = Get.arguments as ProductModel;
    final CartController _cartController = Get.find<CartController>();
    RxInt quantity = 1.obs; // Local quantity state

    return Scaffold(
      appBar: CentreTitleAppBar(
        title: Text(
          StringConstent.productDetails,
          // style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
      ),
      body: Column(
        children: [
          // 1. Product Image - 20% of screen height
          ProductImage(
            image: product.image,
            height: MySizes.productImageHeight.clamp(190, 300),
            isAsset: true,
            fit: BoxFit.contain,
          ),

          // 2. Scrollable product content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Price Text
                      PriceText(product.price),
                      // Text(
                      //   '\$${product.price.toStringAsFixed(2)}',
                      //   style: theme.textTheme.titleLarge?.copyWith(
                      //     color: theme.primaryColor,
                      //   ),
                      // ),
                      Obx(
                        () => QuantityStepper(
                          quantity: quantity.value,
                          onIncrement: () => quantity.value++,
                          onDecrement: () =>
                              quantity.value > 1 ? quantity.value-- : null,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // RatingWidget(rating: product.rating),
                  const SizedBox(height: 20),
                  Text('Description', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    product.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.textTheme.bodyMedium?.color?.withValues(
                        alpha: 0.8,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AddToCartButton(
        onPressed: () {
          _cartController.addToCart(
            CartItemModel.fromProduct(product, quantity: quantity.value),
          );

          Get.back(); // Navigate back to the previous screen
          print("Add to cart pressed for ${quantity.value} items");
        },
      ),
    );
  }
}
