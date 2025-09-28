import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class ProductImage extends StatelessWidget {
  final String image;
  final double height;

  const ProductImage({super.key, required this.image, required this.height});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MySizes.paddingMarginMd),
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(image), //AssetImage(image),
            fit: BoxFit.fitHeight,
          ),
        ),
      ),
    );
  }
}
