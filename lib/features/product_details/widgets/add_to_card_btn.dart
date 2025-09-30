import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/utils.dart';
import 'package:my_jwellery/controller/cart_controller.dart';
import 'package:my_jwellery/core/constants/string_constent.dart';

class AddToCartButton extends StatelessWidget {
  final VoidCallback onPressed;
  AddToCartButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed,
          child: Text(
            StringConstent.addToCart,
            // style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
    );
  }
}
