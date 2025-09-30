import 'package:flutter/material.dart';
import 'package:my_jwellery/features/home/widgets/section_title.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class HorizontalCategoryList extends StatelessWidget {
  final String title;
  final List<String> imageUrls; // or List<CategoryModel> for full data
  final void Function(int index)? onTap;

  const HorizontalCategoryList({
    super.key,
    required this.title,
    required this.imageUrls,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        SectionTitle(title),

        // Padding(
        //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
        //   child: Text(title, style: theme.textTheme.titleLarge),
        // ),
        SizedBox(height: MySizes.spaceBtwItems),

        // Horizontal Scroll List
        SizedBox(
          height: 70, // adjust as needed
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            itemCount: imageUrls.length,
            separatorBuilder: (_, _) => SizedBox(width: MySizes.spaceBtwItems),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () => onTap?.call(index),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    imageUrls[index],
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        width: 70,
                        height: 70,
                        color: Colors.grey.shade200,
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 70,
                      height: 70,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.broken_image),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
