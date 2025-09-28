import 'package:get/get.dart';

class CartItemModel {
  String title;
  String image;
  double price;
  int quantity;
  bool selected;

  CartItemModel({
    required this.title,
    required this.image,
    required this.price,
    this.quantity = 1,
    this.selected = true,
  });
}

class CartController extends GetxController {
  final cartItems = <CartItemModel>[
    CartItemModel(title: 'Apple', image: 'assets/img/apple.png', price: 1.99),
    CartItemModel(title: 'Banana', image: 'assets/img/banana.png', price: 0.99),
  ].obs;

  double get totalPrice => cartItems
      .where((item) => item.selected)
      .fold(0.0, (sum, item) => sum + item.price * item.quantity);
}
