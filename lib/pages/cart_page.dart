import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_jwellery/controller/cart_controller.dart';
import 'package:my_jwellery/core/constants/string_constent.dart';
import 'package:my_jwellery/core/widgets/list_divider.dart';
import 'package:my_jwellery/core/widgets/product/cart_item_tile.dart';
import 'package:my_jwellery/core/widgets/product/cart_total_section.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});
  final CartController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: const Text(StringConstent.cart),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () => ListView.separated(
                itemCount: controller.cartItems.length,
                separatorBuilder: (_, __) => const ProfileDivider(),
                itemBuilder: (_, index) {
                  final item = controller.cartItems[index];
                  return CartItemTile(item: item);
                },
              ),
            ),
          ),

          //total and checkout button
          const CartTotalSection(),
        ],
      ),
    );
  }
}
