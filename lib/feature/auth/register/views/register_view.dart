import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app/constants/assets_constant.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../app/styles/app_colour.dart';
import '../../../../app/styles/app_text_style.dart';
import '../constants/register_constant.dart';
import '../controllers/register_controller.dart';
import 'widget/register_form.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.neutral100,
      appBar: RegisterHeader(),
      body: RegisterBody(controller: controller),
      bottomNavigationBar: RegisterBottomNav(),
    );
  }
}

class RegisterHeader extends StatelessWidget implements PreferredSizeWidget {
  const RegisterHeader({super.key});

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
            RegisterConstant.baca,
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

class RegisterBody extends StatelessWidget {
  final RegisterController controller;
  const RegisterBody({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RegisterForm(controller: controller);
  }
}

class RegisterBottomNav extends StatelessWidget {
  const RegisterBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 42.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            RegisterConstant.haveAccount,
            style: AppTextStyle.body2(
              color: AppColor.neutral400,
              fontWeight: AppTextStyle.medium,
            ),
          ),
          GestureDetector(
            onTap: () => Get.offAllNamed(AppRoutes.login),
            child: Text(
              RegisterConstant.login,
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
