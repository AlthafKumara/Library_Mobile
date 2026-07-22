import 'package:get/get.dart';
import 'package:library_mobile/feature/auth/logout/controller/logout_controller.dart';
import '../data/local/hive_service.dart';
import '../data/local/secure_storage.dart';
import '../data/remote/api_client.dart';
import '../repositories/profile_login_repository.dart';
import '../controllers/profile_login_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Infrastructure
    Get.put<HiveService>(HiveService(), permanent: true);
    Get.put<SecureStorageService>(SecureStorageService(), permanent: true);
    Get.put<ApiClient>(ApiClient(), permanent: true);

    // Profile global state
    Get.put<ProfileLoginRepository>(ProfileLoginRepository(), permanent: true);
    Get.put<ProfileLoginController>(ProfileLoginController(), permanent: true);
    Get.put<LogoutController>(LogoutController(), permanent: true);
  }
}
