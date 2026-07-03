import 'dart:developer';

import 'package:get/get.dart';
import '../../../../../app/data/local/secure_storage.dart';
import '../../../../../app/routes/app_routes.dart';
import '../../../../../app/controllers/profile_login_controller.dart';

class SplashController extends GetxController {
  final _isLoading = false.obs;
  final _errorMessage = ''.obs;

  bool get isLoading => _isLoading.value;
  String get errorMessage => _errorMessage.value;

  final SecureStorageService _secureStorage = Get.find();
  final ProfileLoginController _profileController = Get.find();

  @override
  void onInit() {
    super.onInit();
    _checkTokenAndFetchUser();
  }

  Future<void> _checkTokenAndFetchUser() async {
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      // Simulate splash screen delay
      await Future.delayed(const Duration(seconds: 2));

      final token = await _secureStorage.getToken();
      if (token == null || token.isEmpty) {
        Get.offAllNamed(AppRoutes.login);
        return;
      }

      await _profileController.fetchProfile();
      final result = _profileController.data;

      if (result != null) {
        if (result.role == 'admin') {
          // Get.offAllNamed('/admin'); // Uncomment when admin route exists
        } else {
          // Get.offAllNamed(AppRoutes.home); // Uncomment when home route exists
        }
      } else {
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e) {
      _errorMessage.value = e.toString();
      Get.offAllNamed(AppRoutes.login);
    } finally {
      _isLoading.value = false;
    }
  }
}
