import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_jwellery/core/widgets/list_divider.dart';
import 'package:my_jwellery/core/widgets/listtile/profile_item_list.dart';
import 'package:my_jwellery/data/model/product_model.dart';
import 'package:my_jwellery/features/profile/widgets/profile_header.dart';
import 'package:my_jwellery/core/constants/sizes.dart';
import 'package:my_jwellery/routes/app_routes.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    ProductModel product = ProductModel(
      id: 1,
      title: "Elegant Necklace",
      description: "A beautiful and elegant necklace for special occasions.",
      price: 79.99,
      category: "jewelery",
      image:
          "https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_QL65_ML3_t.png",
      rating: Rating(rate: 4.5, count: 120),
    );
    return Scaffold(
      // appBar: AppBar(
      //   title: Text(
      //     "Profile",
      //     style: Theme.of(context).textTheme.headlineMedium,
      //   ),
      // ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            ProfileHeader(),
            SizedBox(height: MySizes.defaultSpace),

            // Section: Account Info
            ProfileItemList(
              icon: Icons.info_outline,
              title: "Account Info",
              onTap: () {
                // Navigate to account info
              },
            ),
            const ProfileDivider(),

            ProfileItemList(
              icon: Icons.shopify_sharp,
              title: "product details",
              onTap: () =>
                  Get.toNamed(AppRoutes.productDetails, arguments: product),
            ),
            const ProfileDivider(),
            const ProfileItemList(
              icon: Icons.token_sharp,
              title: "Analytics",
              onTap: null,
            ),
            const ProfileDivider(),
            const ProfileItemList(
              icon: Icons.logout,
              title: "Logout",
              onTap: null,
            ),
          ],
        ),
      ),
    );
  }
}
