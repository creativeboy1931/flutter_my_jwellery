import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:my_jwellery/controller/navigation_controller.dart';
import 'package:my_jwellery/core/constants/string_constent.dart';
import 'package:my_jwellery/core/widgets/appbar/custom_appbar.dart';
import 'package:my_jwellery/features/home/screens/home_screen.dart';
import 'package:my_jwellery/pages/profile_page.dart';

class Dashboard extends StatelessWidget {
  Dashboard({super.key});
  final NavigationController navController = Get.find<NavigationController>();
  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomeScreen(),
      Center(
        child: Text(
          "Wishlist",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      Center(
        child: Text("Cart", style: Theme.of(context).textTheme.headlineMedium),
      ),
      Container(), //profile handled separately
    ];

    return Obx(() {
      if (navController.currentIndex.value == 3) {
        // Profile tab index = 3
        return ProfilePage();

        // return Get.toNamed("/profile"));
      }

      return Scaffold(
        appBar: SimpleCartAppBar(
          title: Text(
            StringConstent.appName,
            // style: Theme.of(context).appBarTheme.titleTextStyle,
          ),
        ),

        body: PageView(
          controller: navController.pageController,
          onPageChanged: navController.onPageChanged,
          children: pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          onTap: navController.changeTab,
          currentIndex: navController.currentIndex.value,
          items: [
            BottomNavigationBarItem(icon: Icon(Iconsax.home), label: "Home"),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.heart),
              label: "Wishlist",
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.shopping_bag),
              label: "Cart",
            ),
            BottomNavigationBarItem(icon: Icon(Iconsax.user), label: "Profile"),
          ],
        ),
      );
    });
  }
}
