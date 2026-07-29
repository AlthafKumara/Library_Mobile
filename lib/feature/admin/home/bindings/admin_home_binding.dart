import 'package:get/get.dart';
import 'package:library_mobile/feature/auth/logout/controller/logout_controller.dart';

class AdminHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LogoutController());
  }
}
  