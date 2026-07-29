import 'package:get/get.dart';
import 'package:library_mobile/feature/auth/complete_profile/controllers/complete_profile_controller.dart';

class CompleteProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CompleteProfileController>(() => CompleteProfileController());
  }
}

