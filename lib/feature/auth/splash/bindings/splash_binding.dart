import 'package:get/get.dart';
import '../../../../app/controllers/profile_login_controller.dart';
import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
    Get.lazyPut(() => ProfileLoginController());
  }
}
