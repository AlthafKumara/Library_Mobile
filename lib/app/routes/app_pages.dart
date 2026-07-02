import 'package:get/get.dart';
import 'app_routes.dart';
import 'package:flutter/material.dart';

// Placeholder widgets for pages
class SplashView extends StatelessWidget { const SplashView({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Splash'))); }
class LoginView extends StatelessWidget { const LoginView({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Login'))); }
class HomeView extends StatelessWidget { const HomeView({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Home'))); }

class AppPages {
  AppPages._();
  
  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
    ),
  ];
}
