import 'package:get/get.dart';
import 'package:library_mobile/feature/user/home/views/home_view.dart';
import '../../feature/auth/login/views/login_view.dart';
import '../../feature/auth/login/bindings/login_binding.dart';
import '../../feature/auth/register/views/register_view.dart';
import '../../feature/auth/register/bindings/register_binding.dart';
import 'app_routes.dart';
import 'package:flutter/material.dart';

// Placeholder widgets for pages
import '../../feature/auth/splash/views/splash_view.dart';
import '../../feature/auth/splash/bindings/splash_binding.dart';

class AppPages {
  AppPages._();

  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(name: AppRoutes.home, page: () => const HomeView()),
    GetPage(
      name: AppRoutes.completeProfile,
      page: () => const Scaffold(body: Center(child: Text('Complete Profile'))),
    ),
    GetPage(
      name: AppRoutes.adminHome,
      page: () => const Scaffold(body: Center(child: Text('Admin Home'))),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
  ];
}
