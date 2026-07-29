import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_mobile/app/constants/assets_constant.dart';
import 'package:library_mobile/app/styles/app_colour.dart';
import 'package:library_mobile/app/styles/app_text_style.dart';
import 'package:library_mobile/app/widgets/custom_button_large.dart';
import 'package:library_mobile/feature/auth/complete_profile/constant/complete_profile_constant.dart';
import 'package:library_mobile/feature/auth/complete_profile/controllers/complete_profile_controller.dart';
import 'package:library_mobile/feature/auth/complete_profile/views/widget/complete_profile_form.dart';

class CompleteProfileView extends GetView<CompleteProfileController> {
  const CompleteProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.neutral100,
      appBar: CompleteProfileHeader(),
      body: CompleteProfileBody(controller: controller),
      bottomNavigationBar: CompleteProfileBottomNav(),
    );
  }
}

class CompleteProfileHeader extends StatelessWidget
    implements PreferredSizeWidget {
  const CompleteProfileHeader({super.key});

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
            CompleteProfile.baca,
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

class CompleteProfileBody extends StatelessWidget {
  final CompleteProfileController controller;
  const CompleteProfileBody({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 40.h, horizontal: 16.w),
        child: CompleteProfileForm(controller: controller),
      ),
    );
  }
}

class CompleteProfileBottomNav extends StatelessWidget {
  const CompleteProfileBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CompleteProfileController>();
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 42.h, horizontal: 16.w),
      child: Obx(
        () => CustomButtonLarge.primarylarge(
          text: CompleteProfile.submitButton,
          onPressed: controller.isLoading
              ? null
              : () => controller.handleCompleteProfile(),
        ),
      ),
    );
  }
}

