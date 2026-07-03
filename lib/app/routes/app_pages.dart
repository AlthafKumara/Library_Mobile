import 'package:get/get.dart';
import 'package:library_mobile/feature/auth/login/views/login_view.dart';
import 'app_routes.dart';
import 'package:flutter/material.dart';

// Placeholder widgets for pages
import '../../feature/auth/splash/views/splash_view.dart';
import '../../feature/auth/splash/bindings/splash_binding.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Home')));
}

class AppPages {
  AppPages._();

  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(name: AppRoutes.login, page: () => const LoginView()),
    GetPage(name: AppRoutes.home, page: () => const HomeView()),
  ];
}
