// lib/feature/auth/register/controllers/register_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_mobile/app/data/local/secure_storage.dart';
import 'package:library_mobile/app/routes/app_routes.dart';
import 'package:library_mobile/app/widgets/custom_snackbar.dart';
import 'package:library_mobile/feature/auth/register/repositories/register_repository.dart';

class RegisterController extends GetxController {
  final GlobalKey<FormState> registerKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmpasswordController =
      TextEditingController();

  var isObsecureText = true.obs;
  var isLoading = false.obs;

  final RegisterRepository _repository = Get.find();
  final SecureStorageService _secureStorage = Get.find();

  void handleObsecure() {
    isObsecureText.value = !isObsecureText.value;
  }

  Future<void> handleRegister() async {
    if (!registerKey.currentState!.validate() || isLoading.value) return;

    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmpasswordController.text;

    isLoading.value = true;
    try {
      final response = await _repository.register(
        email,
        password,
        confirmPassword,
      );

      if (response.isSuccess && response.data != null) {
        final accessToken = response.data!.accessToken;
        await _secureStorage.saveToken(accessToken);

        CustomSnackbar.succesSnackbar(response.message);

        Get.offAllNamed(AppRoutes.completeProfile);
      } else {
        CustomSnackbar.failedSnackbar(response.message);
      }
    } catch (e) {
      CustomSnackbar.failedSnackbar(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmpasswordController.dispose();
    super.dispose();
  }
}
