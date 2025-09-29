import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_jwellery/core/constants/app_color.dart';
import 'package:my_jwellery/core/widgets/iconbtn/back_arrow.dart';
import 'package:my_jwellery/core/widgets/them_switch.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Pick gradient colors based on theme
    final Color gradientStart = isDark
        ? AppColors.gradientStartDark
        : AppColors.gradientStartLight;

    final Color gradientEnd = isDark
        ? AppColors.gradientEndDark
        : AppColors.gradientEndLight;

    final double avatarRadius = 40.r.clamp(30, 65);

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        // Background with gradient
        Container(
          width: double.infinity,
          height: 220.h.clamp(180, 250),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                gradientStart.withAlpha(220),
                gradientEnd.withAlpha(140),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24.0.r),
              bottomRight: Radius.circular(24.0.r),
            ),
            boxShadow: [
              const BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
        ),

        // Profile avatar and text
        Positioned(
          bottom: 15.h.clamp(12, 20),
          left: 0,
          right: 0,
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Avatar
                  CircleAvatar(
                    radius: avatarRadius,
                    backgroundImage: const AssetImage('assets/img/user.png'),
                  ),

                  // Edit icon
                  Positioned(
                    bottom: 0,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondary,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 2),
                      ),
                      child: Icon(Icons.edit, size: 16, color: AppColors.white),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Name
              Text(
                "John Doe",
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),

              // Email
              Text(
                "john.doe@email.com",
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onPrimary.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ),

        // Back button
        Positioned(top: 17.0.r.clamp(15.0, 25.0), left: 0, child: BackArrow()),

        // Theme toggle button
        Positioned(
          top: 27.0.r.clamp(22.0, 30.0),
          right: 22.0.r.clamp(17.0, 25.0),
          child: ThemeSwitchButton(),
        ),
      ],
    );
  }
}

/*class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Pick gradient colors based on theme
    final Color gradientStart = isDark
        ? AppColors.gradientStartDark
        : AppColors.gradientStartLight;

    final Color gradientEnd = isDark
        ? AppColors.gradientEndDark
        : AppColors.gradientEndLight;
    final double avatarRadius = 40.r.clamp(30, 65);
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
                gradientStart.withAlpha(200),
                gradientEnd.withAlpha(180),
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
                    radius: avatarRadius,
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
              Text(
                "John Doe",
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),
              Text(
                "john.doe@email.com",
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onPrimary.withValues(alpha: 0.8),
                ),
              ),

              // Text("John Doe", style: theme.textTheme.titleMedium),
              // Text("john.doe@email.com", style: theme.textTheme.bodySmall),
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
}*/
