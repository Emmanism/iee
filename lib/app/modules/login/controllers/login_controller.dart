import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_ietech/app/routes/app_pages.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final obscurePassword = true.obs;

  void toggleObscurePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void onLogin() {
    Get.offAllNamed<void>(Routes.WRAPPER);
  }

  void onGoogleLogin() {
    Get.offAllNamed<void>(Routes.WRAPPER);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
