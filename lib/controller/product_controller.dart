import 'package:get/get.dart';
import 'package:my_jwellery/data/model/product_model.dart';
import 'package:my_jwellery/data/services/product_services.dart';

class ProductController extends GetxController {
  final _productService = ProductServices();
  RxInt quantity = 1.obs;
  var isLoading = false.obs;
  var productList = <ProductModel>[].obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      final result = await _productService.fetchProducts();
      productList.value = result;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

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
    Get.snackbar("Cart", "Added ${product.title} to cart");
  }
}
