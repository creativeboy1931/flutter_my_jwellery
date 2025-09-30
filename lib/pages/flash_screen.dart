import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:my_jwellery/core/constants/string_constent.dart';
import 'package:my_jwellery/routes/app_routes.dart';

class FlashScreen extends StatefulWidget {
  const FlashScreen({super.key});

  @override
  State<FlashScreen> createState() => _FlashScreenState();
}

class _FlashScreenState extends State<FlashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Get.offNamed(AppRoutes.home);
      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => NextScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          StringConstent.welcomeText,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
