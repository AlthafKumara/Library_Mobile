import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/data/local/secure_storage.dart';
import '../../../../app/repositories/profile_login_repository.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../app/widgets/custom_snackbar.dart';
import '../repositories/login_repository.dart';

class LoginController extends GetxController {
  final GlobalKey<FormState> loginKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final isObsecureText = true.obs;
  final isLoading = false.obs;

  final LoginRepository _repository = LoginRepository();
  final ProfileLoginRepository _profileRepository = ProfileLoginRepository();
  final SecureStorageService _secureStorage = Get.find();

  void handleLogin() async {
    if (!loginKey.currentState!.validate() || isLoading.value == true) {
      return;
    }

    final email = emailController.text.trim();
    final password = passwordController.text;

    isLoading.value = true;
    try {
      final loginResponse = await _repository.login(email, password);

      if (loginResponse.isSuccess && loginResponse.data != null) {
        final accessToken = loginResponse.data!.accessToken;
        await _secureStorage.saveToken(accessToken);

        // Fetch profile
        final profileResponse = await _profileRepository.getLoginUser();

        if (profileResponse.isSuccess && profileResponse.data != null) {
          final profileData = profileResponse.data!;
          final role = profileData.role;

          if (role == 'admin') {
            CustomSnackbar.succesSnackbar(loginResponse.message);
            Get.offAllNamed(AppRoutes.adminHome);
            return;
          } else {
            CustomSnackbar.succesSnackbar(loginResponse.message);
            Get.offAllNamed(AppRoutes.home);
            return;
          }
        } else {
          if (profileResponse.isSuccess && profileResponse.data == null) {
            CustomSnackbar.succesSnackbar(
              "Berhasil login, Selesaikan Data Profile Terlebih Dahulu",
            );
            Get.offAllNamed(AppRoutes.completeProfile);
            return;
          } else {
            log("RUNNING ELSE DARI FETCH PROFILE");
            CustomSnackbar.failedSnackbar(profileResponse.message);
            return;
          }
        }
      } else {
        CustomSnackbar.failedSnackbar(loginResponse.message);
        return;
      }
    } catch (e) {
      log("RUNNING ELSE DARI CATCH");
      CustomSnackbar.failedSnackbar(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void handleObsecure() {
    isObsecureText.value = !isObsecureText.value;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
