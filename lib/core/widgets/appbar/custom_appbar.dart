import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:my_jwellery/controller/cart_controller.dart';
import 'package:my_jwellery/core/constants/app_color.dart';
import 'package:my_jwellery/core/constants/sizes.dart';
import 'package:my_jwellery/routes/app_routes.dart';

class SimpleCartAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final bool showBackArrow;
  final IconData? leadingIcon;
  final VoidCallback? leadingOnPressed;
  // final List<Widget>? actions;

  const SimpleCartAppBar({
    super.key,
    this.title,
    this.showBackArrow = false,
    this.leadingIcon,
    this.leadingOnPressed,
    // this.actions,
  });

  @override
  Widget build(BuildContext context) {
    // final dark = THelperFunctions.isDarkMode(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    double paddingRight = MySizes.paddingMarginMd;
    return AppBar(
      automaticallyImplyLeading: false,
      titleSpacing: MySizes.titleSpace,
      leading: showBackArrow
          ? IconButton(
              onPressed: () => Get.back(),
              icon: Icon(
                Icons.arrow_left,
                // color: dark ? AppColors.white : AppColors.dark,
              ),
            )
          : leadingIcon != null
          ? IconButton(
              onPressed: leadingOnPressed,
              icon: Icon(
                leadingIcon,
                // color: dark ? AppColors.white : AppColors.dark,
              ),
            )
          : null,
      title: title,
      actions: [
        Padding(
          padding: EdgeInsets.only(right: paddingRight),
          child: Row(
            children: [
              Obx(() {
                return cartIconWithBadge(
                  count: Get.find<CartController>().cartItems.length,
                  onTap: () => Get.toNamed(AppRoutes.cart),
                );
              }),
              SizedBox(width: 15.w),
              userProfileIcon(onTap: () => Get.toNamed(AppRoutes.profile)),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(MySizes.appBarHeight);
}

//shopping cart icon with badge
Widget cartIconWithBadge({int count = 0, VoidCallback? onTap}) {
  double badgeSize = 16.w.clamp(15.0, 16.0);
  return GestureDetector(
    onTap: onTap,
    child: Stack(
      alignment: Alignment.topRight,
      clipBehavior: Clip.none,
      children: [
        Icon(Icons.shopping_cart, size: MySizes.iconXMd),
        if (count > 0)
          Positioned(
            right: -3.0,
            top: -3.0,
            child: Container(
              padding: EdgeInsets.all(2.0),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(15.r),
              ),
              constraints: BoxConstraints(
                minWidth: badgeSize,
                minHeight: badgeSize,
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  fontSize: 8.sp.clamp(6.0, 9.0),
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    ),
  );
}

Widget userProfileIcon({VoidCallback? onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: CircleAvatar(
      radius: MySizes.iconXMd / 2,
      backgroundImage: const AssetImage('assets/img/user.png'),
    ),
  );
}
