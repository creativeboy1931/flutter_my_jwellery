import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_jwellery/pages/profile_page.dart';

class NavigationController extends GetxController {
  // Tracks the current tab index
  final Rx<int> currentIndex = 0.obs;

  // Controls the swipe/page navigation
  late PageController pageController;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
  }

  void changeTab(int index) {
    if (index == 3) {
      // If Profile tab is selected, do not change the page
      Get.to(() => ProfilePage());
    } else {
      currentIndex.value = index;
      pageController.jumpToPage(index);
    }
  }

  void onPageChanged(int index) {
    if (index == 3) {
      // If Profile tab is switched, do not change the page
      // Get.to(() => ProfilePage());
      // Swipe to profile tab, push profile screen
      Future.microtask(() => Get.to(() => ProfilePage()));
      // Revert page back to previous index to prevent profile showing inside PageView
      pageController.jumpToPage(currentIndex.value);
    } else {
      currentIndex.value = index;
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
