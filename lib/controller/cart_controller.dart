import 'package:get/get.dart';
import 'package:my_jwellery/data/model/cart_item_model.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class CartController extends GetxController {
  final RxList<CartItemModel> _cartItems = <CartItemModel>[].obs;

  List<CartItemModel> get cartItems => _cartItems;

  @override
  void onInit() {
    super.onInit();
    loadCartFromStorage();
  }

  void addToCart(CartItemModel item) {
    final index = _cartItems.indexWhere((e) => e.id == item.id);
    if (index != -1) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(item);
    }
    saveCartToStorage();
  }

  /// Get total unique items (for badge)
  int get cartBadgeCount => _cartItems.length;

  void removeFromCart(int id) {
    _cartItems.removeWhere((item) => item.id == id);
    saveCartToStorage();
  }

  /// Update quantity
  void updateQuantity(CartItemModel item, int quantity) {
    final index = _cartItems.indexWhere((i) => i.id == item.id);
    if (index != -1) {
      _cartItems[index].quantity = quantity.clamp(1, 999); // Avoid negative qty
      _cartItems.refresh(); // Trigger UI update
      saveCartToStorage();
    }
  }

  void clearCart() {
    _cartItems.clear();
    saveCartToStorage();
  }

  double get total =>
      _cartItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));

  // ✅ Shared Preferences
  Future<void> saveCartToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final encodedData = jsonEncode(_cartItems.map((e) => e.toJson()).toList());
    await prefs.setString('cart', encodedData);
  }

  Future<void> loadCartFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('cart');
    if (jsonString != null) {
      final decoded = jsonDecode(jsonString) as List;
      _cartItems.value = decoded
          .map((item) => CartItemModel.fromJson(item))
          .toList();
    }
  }
}
