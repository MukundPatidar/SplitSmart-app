import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../../data/services/api/auth_service.dart';
import '../../../utils/validator.dart';

class SignupController extends GetxController {
  SignupController({AuthService? authService})
    : _authService = authService ?? AuthService();

  final AuthService _authService;

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final passwordController = TextEditingController();

  final obscurePassword = true.obs;
  final isLoading = false.obs;

  void togglePasswordVisibility() => obscurePassword.toggle();

  Future<void> submitSignup() async {
    if (isLoading.value) return;
    if (!(formKey.currentState?.validate() ?? false)) return;

    isLoading.value = true;
    try {
      await _authService.signup(
        name: nameController.text.trim(),
        mobileNo: Validator.normalizeMobile(mobileController.text),
        password: passwordController.text,
      );

      Get.snackbar(
        'Success',
        'Account created successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.offAllNamed(Routes.home);
    } catch (e) {
      final message = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar(
        'Signup Failed',
        message.isEmpty ? 'Something went wrong. Please try again.' : message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void goToLogin() {
    Get.offNamed(Routes.LOGIN);
  }

  @override
  void onClose() {
    nameController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
