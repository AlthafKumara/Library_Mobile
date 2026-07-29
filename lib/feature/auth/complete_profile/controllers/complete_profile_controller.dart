// lib/feature/auth/complete_profile/controllers/complete_profile_controller.dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:library_mobile/app/controllers/profile_login_controller.dart';
import 'package:library_mobile/app/routes/app_routes.dart';
import 'package:library_mobile/app/widgets/custom_snackbar.dart';
import 'package:library_mobile/feature/auth/complete_profile/repositories/complete_profile_repository.dart';

class CompleteProfileController extends GetxController {
  // ============ Dependencies =============== //
  final completeProfileRepo = CompleteProfileRepository();
  final profileLoginC = Get.find<ProfileLoginController>();

  // ============= Variables =============== //
  final nameController = TextEditingController();
  final completeprofilekey = GlobalKey<FormState>();

  var gender = RxnString();
  Rx<File?> selectedImage = Rx<File?>(null);

  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  // ============== Functions =============== //

  /// Opens the device gallery and sets [selectedImage].
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (picked != null) {
      selectedImage.value = File(picked.path);
    }
  }

  /// Validates form, uploads photo (if any), then calls completeProfile.
  Future<void> handleCompleteProfile() async {
    if (!completeprofilekey.currentState!.validate()) return;
    if (gender.value == null) {
      CustomSnackbar.failedSnackbar('Please select a gender.');
      return;
    }
    if (_isLoading.value) return;

    _isLoading.value = true;
    try {
      String? photoUrl;

      // 1. Upload photo first (if user picked one)
      if (selectedImage.value != null) {
        photoUrl = await completeProfileRepo.uploadPhotoProfile(
          selectedImage.value!,
        );
      }

      // 2. Complete profile
      final response = await completeProfileRepo.completeProfile(
        name: nameController.text.trim(),
        gender: gender.value!,
        photoUrl: photoUrl,
      );

      if (response.isSuccess) {
        CustomSnackbar.succesSnackbar(
          response.message.isNotEmpty
              ? response.message
              : 'Your account has been set up successfully!',
        );
        final userDataLogin = profileLoginC.data.value;
        if (userDataLogin?.role == "admin") {
          Get.offAllNamed(AppRoutes.adminHome);
        } else {
          Get.offAllNamed(AppRoutes.home);
        }
      } else {
        CustomSnackbar.failedSnackbar(response.message);
      }
    } catch (e) {
      CustomSnackbar.failedSnackbar(e.toString());
    } finally {
      _isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
