import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:my_jwellery/core/widgets/card/product_card.dart';
import 'package:my_jwellery/data/model/product_model.dart';
import 'package:my_jwellery/pages/product_detail_page.dart';

class ProductGridSection extends StatelessWidget {
  const ProductGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: sampleProducts.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 3 / 4,
        ),
        itemBuilder: (ctx, i) {
          final product = sampleProducts[i];
          return ProductCard(
            product: product,
            onTap: () {
              print('Tapped on product: ${product.name}');
              Get.to(() => const ProductDetailPage(), arguments: product);
            },
            onAddToCart: () {
              print('Added to cart: ${product.name}');
            },
          );
        },
      ),
    );
  }
}
