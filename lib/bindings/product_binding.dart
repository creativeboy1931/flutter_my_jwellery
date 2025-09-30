import 'package:get/get.dart';
import 'package:my_jwellery/controller/cart_controller.dart';
import 'package:my_jwellery/controller/product_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(() => ProductController(), fenix: true);
    Get.lazyPut<CartController>(() => CartController(), fenix: true);
  }
}
