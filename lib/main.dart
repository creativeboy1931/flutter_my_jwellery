import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:my_jwellery/controller/theme_controller.dart';
import 'package:my_jwellery/core/theme/theme.dart';
import 'package:my_jwellery/routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // final Brightness platformBrightness =
  //     WidgetsBinding.instance.platformDispatcher.platformBrightness;

  // final themeController = Get.put(ThemeController());
  // themeController.initializeTheme(platformBrightness);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: MyAppTheme.lightTheme,
          darkTheme: MyAppTheme.darkTheme,
          themeMode: ThemeMode.system,
          initialRoute: AppRoutes.splash,
          getPages: AppRoutes.pages,
          defaultTransition: Transition.fadeIn,
          transitionDuration: const Duration(milliseconds: 250),
          builder: (context, widget) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(1.0)),
              child: widget!,
            );
          },
        );
      },
      child: const SizedBox(), // Just required to avoid null, not actually used
    );
    // return GetMaterialApp(
    //   title: 'Flutter Demo',
    //   theme: MyAppTheme.lightTheme,
    //   themeMode: ThemeMode.system,
    //   darkTheme: MyAppTheme.darkTheme,
    //   initialRoute: AppRoutes.splash,
    //   getPages: AppRoutes.pages,
    //   defaultTransition: Transition.fadeIn, // Optional transition type
    //   transitionDuration: Duration(
    //     milliseconds: 250,
    //   ), // Optional duration for transitions
    // );
  }
}
