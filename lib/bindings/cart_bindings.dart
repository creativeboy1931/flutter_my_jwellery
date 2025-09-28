import 'package:get/get.dart';
import 'package:my_jwellery/controller/cart_controller.dart';

class CartBindings extends Bindings {
  @override
  void dependencies() {
    //  inject dio client
    Get.lazyPut<CartController>(() => CartController(), fenix: true);
  }
}
