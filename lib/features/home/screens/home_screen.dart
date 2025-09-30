import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/sizes.dart';
import 'package:my_jwellery/core/constants/string_constent.dart';
import 'package:my_jwellery/features/home/widgets/horizontal_category_list.dart';
import 'package:my_jwellery/features/home/widgets/product_grid_section.dart';
import 'package:my_jwellery/features/home/widgets/sales_chart.dart';
import 'package:my_jwellery/features/home/widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: MySizes.spaceBtwItems),
          //char section
          SalesChart(data: salesData),
          //horizontal listview
          HorizontalCategoryList(
            title: StringConstent.popularCategory,
            imageUrls: [
              'https://freepngimg.com/thumb/cooking_tools/4-2-cooking-tools-png-image-thumb.png',
              'https://www.pngall.com/wp-content/uploads/1/Electronic.png',
              'https://img.freepik.com/premium-photo/computer-accessories-isolated-white-background_621955-44032.jpg',
              'https://www.pngall.com/wp-content/uploads/1/Electronic.png',
              'https://img.freepik.com/premium-photo/computer-accessories-isolated-white-background_621955-44032.jpg',
              'https://freepngimg.com/thumb/cooking_tools/4-2-cooking-tools-png-image-thumb.png',
              'https://www.pngall.com/wp-content/uploads/1/Electronic.png',
              'https://img.freepik.com/premium-photo/computer-accessories-isolated-white-background_621955-44032.jpg',
              'https://freepngimg.com/thumb/cooking_tools/4-2-cooking-tools-png-image-thumb.png',
              'https://www.pngall.com/wp-content/uploads/1/Electronic.png',
              // Add more image URLs as needed
            ],
            onTap: (index) {
              // Handle category tap
              print('Tapped on category at index: $index');
            },
          ),
          SizedBox(height: MySizes.spaceBtwSections),

          //products grid
          SectionTitle(StringConstent.productDetails),
          SizedBox(child: ProductGridSection()),
        ],
      ),
    );
  }
}
