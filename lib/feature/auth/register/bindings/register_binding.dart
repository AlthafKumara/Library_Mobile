// lib/feature/auth/register/bindings/register_binding.dart

import 'package:get/get.dart';
import 'package:library_mobile/feature/auth/register/controllers/register_controller.dart';
import 'package:library_mobile/feature/auth/register/repositories/register_repository.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterRepository>(() => RegisterRepository());
    Get.lazyPut<RegisterController>(() => RegisterController());
  }
}
