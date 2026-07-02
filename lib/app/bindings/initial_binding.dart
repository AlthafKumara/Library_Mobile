import 'package:get/get.dart';
import '../data/local/hive_service.dart';
import '../data/local/secure_storage.dart';
import '../data/remote/api_client.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Infrastructure
    Get.put<HiveService>(HiveService(), permanent: true);
    Get.put<SecureStorageService>(SecureStorageService(), permanent: true);
    Get.put<ApiClient>(ApiClient(), permanent: true);
  }
}
