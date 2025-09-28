import 'package:get/get.dart';
import 'package:my_jwellery/data/model/product_model.dart';

class ProductController extends GetxController {
  RxInt quantity = 1.obs;

  void increaseQuantity() {
    quantity.value++;
  }

  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }

  void addToCart(ProductModel product) {
    // handle add to cart logic
    Get.snackbar("Cart", "Added ${product.name} to cart");
  }
}
