import 'package:finsight_app/app/constant/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class PageTransition {
  static Future<void> toNamed(String route) async {
    await _showLottieAndNavigate(() => Get.toNamed(route));
  }

  static Future<void> to(Widget page) async {
    await _showLottieAndNavigate(() => Get.to(
      () => page,
      transition: Transition.fadeIn,
      duration: const Duration(milliseconds: 500),
    ));
  }

  static Future<void> back() async {
    await _showLottieAndNavigate(() => Get.back());
  }

  static Future<void> backToHome() async {
    await _showLottieAndNavigate(() => Get.offAllNamed('/home'));
  }

  static Future<void> _showLottieAndNavigate(Function navigationAction) async {
    Get.dialog(
      Material(
        color: AppColor.primaryYellow,
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Lottie.asset(
            'assets/lottie/loadingbee.json',
            fit: BoxFit.cover,
        
          ),
        ),
      ),
      barrierDismissible: false,
      barrierColor: Colors.transparent,
      useSafeArea: false,
    );

    await Future.delayed(const Duration(seconds: 5));

    if (Get.isDialogOpen == true) {
      Get.back();
    }

    navigationAction();
  }
}