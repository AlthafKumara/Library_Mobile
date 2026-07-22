import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app/constants/assets_constant.dart';
import '../../../../app/styles/app_colour.dart';
import '../../../../app/styles/app_text_style.dart';
import '../constant/login_contstant.dart';
import '../controllers/login_controller.dart';
import 'widget/login_form.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.neutral100,
      appBar: const LoginHeader(),
      body: LoginBody(c: controller),
      bottomNavigationBar: LoginBottomNav(),
    );
  }
}

class LoginHeader extends StatelessWidget implements PreferredSizeWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      scrolledUnderElevation: 0,
      backgroundColor: AppColor.neutral100,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 26.w,
            height: 26.w,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AssetConstant.mainLogo),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Text(
            LoginContstant.baca,
            style: AppTextStyle.heading4(
              color: AppColor.neutral900,
              fontWeight: AppTextStyle.semiBold,
            ),
          ),
        ],
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class LoginBody extends StatelessWidget {
  final LoginController c;
  const LoginBody({super.key, required this.c});

  @override
  Widget build(BuildContext context) {
    return LoginForm(c: c);
  }
}

class LoginBottomNav extends StatelessWidget {
  const LoginBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 42.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            LoginContstant.dontHaveAccount,
            style: AppTextStyle.body2(
              color: AppColor.neutral400,
              fontWeight: AppTextStyle.medium,
            ),
          ),
          GestureDetector(
            // onTap: () => Get.offAllNamed(newRouteName), // ROUTE TO REGISTER
            child: Text(
              LoginContstant.registerHere,
              style: AppTextStyle.body2(
                color: AppColor.primary500,
                fontWeight: AppTextStyle.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
