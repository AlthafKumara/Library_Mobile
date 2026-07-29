import 'package:get/get.dart';
import 'package:library_mobile/feature/admin/home/bindings/admin_home_binding.dart';
import 'package:library_mobile/feature/admin/home/views/admin_home_view.dart';
import 'package:library_mobile/feature/auth/complete_profile/bindings/complete_profile_binding.dart';
import 'package:library_mobile/feature/auth/complete_profile/views/complete_profile_view.dart';
import 'package:library_mobile/feature/user/home/bindings/user_home_binding.dart';
import 'package:library_mobile/feature/user/home/views/user_home_view.dart';
import '../../feature/auth/login/views/login_view.dart';
import '../../feature/auth/login/bindings/login_binding.dart';
import '../../feature/auth/register/views/register_view.dart';
import '../../feature/auth/register/bindings/register_binding.dart';
import 'app_routes.dart';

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
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: UserHomeBinding(),
    ),
    GetPage(
      name: AppRoutes.completeProfile,
      page: () => const CompleteProfileView(),
      binding: CompleteProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.adminHome,
      page: () => AdminHomeView(),
      binding: AdminHomeBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
  ];
}
