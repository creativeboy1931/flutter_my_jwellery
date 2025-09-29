import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

// class ProductImage extends StatelessWidget {
//   final String image;
//   final double? height;
//   final double? width;
//   final BoxFit? fit;

//   const ProductImage({
//     super.key,
//     required this.image,
//     this.height = double.infinity,
//     this.width = double.infinity,
//     this.fit = BoxFit.contain,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(top: MySizes.paddingMarginMd),
//       child: Container(
//         height: height,
//         width: double.infinity,
//         decoration: BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage(
//               image,
//             ), //NetworkImage(image), //AssetImage(image),
//             fit: fit,
//           ),
//         ),
//       ),
//     );
//   }
// }

class ProductImage extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final bool isAsset; // default is false, meaning network image

  const ProductImage({
    super.key,
    required this.image,
    this.height = double.infinity,
    this.width = double.infinity,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.isAsset = false,
  });

  @override
  Widget build(BuildContext context) {
    final imageWidget = isAsset
        ? Image.network(
            image,
            fit: fit,
            width: width,
            height: height,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const Center(child: CircularProgressIndicator());
            },
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.broken_image),
          )
        : Image.asset(image, fit: fit, width: width, height: height);

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: imageWidget,
    );
  }
}
