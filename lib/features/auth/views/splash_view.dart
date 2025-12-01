import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app_routes.dart';

class SplashView extends StatelessWidget {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed(Routes.onboarding);
    });
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFF6A1B9A),
        child: const Center(
          child: Text('Spliterooo', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
