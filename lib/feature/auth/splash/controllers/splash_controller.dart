import 'package:get/get.dart';

import '../../../../../app/controllers/profile_login_controller.dart';
import '../../../../../app/data/local/secure_storage.dart';
import '../../../../../app/routes/app_routes.dart';
import '../../../../../app/widgets/custom_snackbar.dart';

class SplashController extends GetxController {
  final isLoading = false.obs;
  final errormessage = ''.obs;

  final SecureStorageService _secureStorage = Get.find();
  final ProfileLoginController _profileController = Get.find();

  @override
  void onInit() {
    super.onInit();
    _checkTokenAndFetchUser();
  }

  Future<void> _checkTokenAndFetchUser() async {
    try {
      isLoading.value = true;
      errormessage.value = '';

      // Simulate splash screen delay
      await Future.delayed(const Duration(seconds: 2));

      final token = await _secureStorage.getToken();
      if (token == null || token.isEmpty) {
        Get.offAllNamed(AppRoutes.login);
        return;
      }

      await _profileController.fetchProfile();
      final result = _profileController.data.value;

      if (result != null) {
        // Token valid + profile complete: navigate by role
        if (result.role == 'admin') {
          Get.offAllNamed(AppRoutes.adminHome);
        } else {
          Get.offAllNamed(AppRoutes.home);
        }
      } else {
        // Token valid but profile not yet completed — go to complete profile
        Get.offAllNamed(AppRoutes.completeProfile);
      }
    } catch (e) {
      // Network error, 401, or other unexpected failure — go to login
      errormessage.value = e.toString();
      CustomSnackbar.failedSnackbar(e.toString());
      Get.offAllNamed(AppRoutes.login);
    } finally {
      isLoading.value = false;
    }
  }
}
