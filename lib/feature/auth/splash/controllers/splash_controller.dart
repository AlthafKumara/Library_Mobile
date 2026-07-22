import 'package:get/get.dart';

import '../../../../../app/controllers/profile_login_controller.dart';
import '../../../../../app/data/local/secure_storage.dart';
import '../../../../../app/routes/app_routes.dart';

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
        if (result.role == 'admin') {
          Get.offAllNamed(AppRoutes.adminHome);
        } else {
          Get.offAllNamed(AppRoutes.home);
        }
      } else {
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e) {
      errormessage.value = e.toString();
      Get.offAllNamed(AppRoutes.login);
    } finally {
      isLoading.value = false;
    }
  }
}
