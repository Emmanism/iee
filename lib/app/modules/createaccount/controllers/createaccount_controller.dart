import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateaccountController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final obscurePassword = true.obs;

  void toggleObscurePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void onSignUp() {
    // TODO: wire API / validation
  }

  void onGoogleSignUp() {
    // TODO: Google sign-in
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
