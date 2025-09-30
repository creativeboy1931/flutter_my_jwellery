import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:my_jwellery/bindings/product_binding.dart';
import 'package:my_jwellery/controller/cart_controller.dart';
import 'package:my_jwellery/controller/product_controller.dart';
import 'package:my_jwellery/core/widgets/card/product_card.dart';
import 'package:my_jwellery/data/model/cart_item_model.dart';
import 'package:my_jwellery/data/model/product_model.dart';
import 'package:my_jwellery/pages/product_detail_page.dart';

class ProductGridSection extends StatelessWidget {
  ProductGridSection({super.key});
  final ProductController controller = Get.find<ProductController>();
  final CartController cartController = Get.find<CartController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final products = controller.productList;

      if (products.isEmpty) {
        return const Center(child: Text("No products found."));
      }

      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 3 / 4,
          ),
          itemBuilder: (ctx, i) {
            final product = products[i];
            return ProductCard(
              product: product,
              onTap: () {
                Get.to(() => const ProductDetailPage(), arguments: product);
              },
              onAddToCart: () {
                cartController.addToCart(CartItemModel.fromProduct(product));
                print('Added to cart: ${product.title}');
              },
            );
          },
        ),
      );
    });
  }
}
