import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_jwellery/controller/product_controller.dart';
import 'package:my_jwellery/core/widgets/appbar/simple_appbar_centre_title.dart';
import 'package:my_jwellery/core/widgets/price_text.dart';
import 'package:my_jwellery/core/widgets/product/qunatity_stepper.dart';
import 'package:my_jwellery/data/model/product_model.dart';
import 'package:my_jwellery/features/product_details/widgets/add_to_card_btn.dart';
import 'package:my_jwellery/features/product_details/widgets/product_image.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.put(ProductController());
    final ProductModel product = Get.arguments as ProductModel;

    return Scaffold(
      appBar: CentreTitleAppBar(
        title: Text(
          'Product Details',
          // style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
      ),
      body: Column(
        children: [
          // 1. Product Image - 20% of screen height
          ProductImage(
            image: product.image,
            height: MySizes.productImageHeight.clamp(190, 300),
          ),

          // 2. Scrollable product content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: theme.textTheme.headlineSmall),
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
                          quantity: controller.quantity.value,
                          onIncrement: controller.increaseQuantity,
                          onDecrement: controller.decreaseQuantity,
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
        onPressed: () => {print("Add to cart pressed")},
      ),
    );
  }
}
