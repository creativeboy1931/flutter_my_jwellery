import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/sizes.dart';

class CentreTitleAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final bool titleCentered;
  const CentreTitleAppBar({super.key, this.title, this.titleCentered = true});
  @override
  Size get preferredSize => Size.fromHeight(MySizes.appBarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title:
          title, //Text(title, style: Theme.of(context).textTheme.titleMedium),
      centerTitle: titleCentered,
      leading: BackButton(),
    );
  }
}
