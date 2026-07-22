import 'package:get/get.dart';
import 'package:library_mobile/app/data/local/secure_storage.dart';
import 'package:library_mobile/app/routes/app_routes.dart';
import 'package:library_mobile/app/widgets/custom_snackbar.dart';
import 'package:library_mobile/feature/auth/logout/repository/logout_repository.dart';

class LogoutController extends GetxController {
  final isLoading = false.obs;

  final LogoutRepository _repository = LogoutRepository();
  final SecureStorageService _secure = Get.find();

  Future<void> handleLogout() async {
    try {
      isLoading.value = true;
      final response = await _repository.logout();

      if (response.isSuccess) {
        CustomSnackbar.succesSnackbar(response.message);
        _secure.clearAll();
        Get.offAllNamed(AppRoutes.login);
      } else {
        CustomSnackbar.failedSnackbar(response.message);
      }
    } catch (e) {
      CustomSnackbar.failedSnackbar(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
