import 'package:get/get.dart';
import 'package:my_jwellery/controller/navigation_controller.dart';
import 'package:my_jwellery/controller/product_controller.dart';
import 'package:my_jwellery/controller/theme_controller.dart';
import 'package:my_jwellery/data/network/dio_client.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    //  inject dio client
    Get.lazyPut<DioClient>(() => DioClient(), fenix: true);
    // Get.lazyPut<ProductController>(() => ProductController(), fenix: true);
    Get.lazyPut<ThemeController>(() => ThemeController(), fenix: true);
    Get.lazyPut<NavigationController>(() => NavigationController());
  }
}
