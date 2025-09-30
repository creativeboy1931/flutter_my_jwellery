import 'package:get/route_manager.dart';
import 'package:my_jwellery/bindings/app_binding.dart';
import 'package:my_jwellery/bindings/cart_bindings.dart';
import 'package:my_jwellery/bindings/dashboard_binding.dart';
import 'package:my_jwellery/bindings/product_binding.dart';
import 'package:my_jwellery/pages/cart_page.dart';
import 'package:my_jwellery/pages/flash_screen.dart';
import 'package:my_jwellery/pages/dashboard.dart';
import 'package:my_jwellery/pages/product_detail_page.dart';
import 'package:my_jwellery/pages/profile_page.dart';

abstract class AppRoutes {
  AppRoutes._();
  static const String splash = '/splash';
  static const String onBoarding = '/onBoarding';
  static const String signIn = '/signIn';
  static const String signUp = '/signUp';
  static const String forgotPassword = '/forgotPassword';
  static const String otpVerification = '/otpVerification';
  static const String resetPassword = '/resetPassword';
  static const String home = '/home';
  static const String productDetails = '/productDetails';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String notifications = '/notifications';
  static const String orderHistory = '/orderHistory';
  static const String wishlist = '/wishlist';
  static const String search = '/search';
  static const String categories = '/categories';
  static const String categoryProducts = '/categoryProducts';
  static const String paymentMethods = '/paymentMethods';
  static const String addPaymentMethod = '/addPaymentMethod';
  static const String editProfile = '/editProfile';

  static final List<GetPage> pages = [
    GetPage(name: splash, page: () => FlashScreen(), binding: AppBinding()),

    GetPage(
      name: home,
      page: () => Dashboard(),
      bindings: [DashboardBinding(), ProductBinding()],
    ), //binding: HomeBinding()

    GetPage(name: profile, page: () => ProfilePage(), bindings: [AppBinding()]),
    GetPage(name: cart, page: () => CartPage(), bindings: [CartBindings()]),
    GetPage(
      name: productDetails,
      page: () => ProductDetailPage(),
      bindings: [ProductBinding()],
    ),
  ];
}
