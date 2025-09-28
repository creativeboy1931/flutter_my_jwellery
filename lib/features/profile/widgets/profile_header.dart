import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_jwellery/core/widgets/iconbtn/back_arrow.dart';
import 'package:my_jwellery/core/widgets/them_switch.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
          width: double.infinity,
          height: 220.h.clamp(180, 250),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                theme.primaryColor.withAlpha(500),
                theme.colorScheme.secondary.withAlpha(700),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24.0.r),
              bottomRight: Radius.circular(24.0.r),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(50),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),

        // Profile avatar and text, overlapping the background
        Positioned(
          bottom: 15.h.clamp(12, 20), // 180 height - 60 (half of avatar radius)
          left: 0,
          right: 0,
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Profile image
                  CircleAvatar(
                    radius: 40.r.clamp(30, 65),
                    backgroundImage: AssetImage('assets/img/user.png'),
                  ),

                  // Edit button on avatar
                  Positioned(
                    bottom: 0,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: theme.primaryColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.edit,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              Text("John Doe", style: theme.textTheme.titleMedium),
              Text("john.doe@email.com", style: theme.textTheme.bodySmall),
            ],
          ),
        ),

        //back button
        Positioned(top: 17.0.r.clamp(15.0, 25.0), left: 0, child: BackArrow()),
        //dark mode toggle can be added here
        Positioned(
          top: 27.0.r.clamp(22.0, 30.0),
          right: 22.0.r.clamp(17.0, 25.0),
          child: ThemeSwitchButton(),
        ),
      ],
    );
  }
}
