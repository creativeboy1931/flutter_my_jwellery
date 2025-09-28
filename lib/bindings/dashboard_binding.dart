import 'package:get/get.dart';
import 'package:my_jwellery/controller/navigation_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    //  inject dio client
    Get.lazyPut<NavigationController>(() => NavigationController());
  }
}
