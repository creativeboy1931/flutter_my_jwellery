import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/sizes.dart';
import 'package:my_jwellery/core/constants/string_constent.dart';
import 'package:my_jwellery/core/widgets/iconbtn/custom_icon_btn.dart';
import 'package:my_jwellery/core/widgets/price_text.dart';
import 'package:my_jwellery/data/model/product_model.dart';
import 'package:my_jwellery/features/product_details/widgets/product_image.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: ProductImage(
                  image: product.image,
                  isAsset: true,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  PriceText(product.price), //prodcut price

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      //
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star_border,
                                color: Colors.amber,
                                size: MySizes.iconXs,
                              ),
                              Icon(
                                Icons.star_half,
                                color: Colors.amber,
                                size: MySizes.iconXs,
                              ),

                              Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: MySizes.iconXs,
                              ),
                            ],
                          ),

                          SizedBox(width: 4),
                          Text(
                            product.rating.rate.toString(),
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                      // add product in cart
                      CustomIconBtn(
                        Icons.add_shopping_cart,
                        size: MySizes.iconXMd,
                        onPressed: onAddToCart,
                      ),
                    ],
                  ),

                  // Text(StringConstent.currency+'${product.price.toStringAsFixed(2)}'),
                  // const SizedBox(height: 8),
                  // ElevatedButton(
                  //   onPressed: onAddToCart,
                  //   child: const Text("Add"),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
