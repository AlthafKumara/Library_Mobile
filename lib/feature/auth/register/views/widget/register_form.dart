import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../app/constants/assets_constant.dart';
import '../../../../../app/styles/app_colour.dart';
import '../../../../../app/styles/app_text_style.dart';
import '../../../../../app/utils/functions/validator.dart';
import '../../../../../app/widgets/custom_button_large.dart';
import '../../../../../app/widgets/custom_textfield.dart';
import '../../constants/register_constant.dart';
import '../../controllers/register_controller.dart';

class RegisterForm extends StatelessWidget {
  final RegisterController controller;
  const RegisterForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 16.w),
        child: Form(
          key: controller.registerKey,
          child: ListView(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  formHeader(),
                  SizedBox(height: 32.h),
                  ..._textFieldForm(controller),
                  SizedBox(height: 40.h),
                  Obx(
                    () => CustomButtonLarge.primarylarge(
                      text: RegisterConstant.registerButton,
                      onPressed: controller.isLoading.value
                          ? null
                          : () => controller.handleRegister(),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  CustomButtonLarge.outlinelarge(
                    prefixicon: Image.asset(
                      AssetConstant.picGoogle,
                      width: 20.w,
                    ),
                    text: RegisterConstant.registerGoogle,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget formHeader() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        RegisterConstant.title,
        style: AppTextStyle.heading3(
          color: AppColor.neutral900,
          fontWeight: AppTextStyle.bold,
        ),
      ),
      SizedBox(height: 8.h),
      Text(
        RegisterConstant.description,
        style: AppTextStyle.description2(
          color: AppColor.neutral400,
          fontWeight: AppTextStyle.medium,
        ),
      ),
    ],
  );
}

List<Widget> _textFieldForm(RegisterController controller) {
  return [
    CustomTextfield.textFieldLarge(
      prefixicon: Image.asset(AssetConstant.iconEmail, width: 20.w),
      label: RegisterConstant.emaillabel,
      hintText: RegisterConstant.emailHint,
      controller: controller.emailController,
      isObsecureText: false,
      maxLines: 1,
      keyBoardType: TextInputType.emailAddress,
      enabled: true,
      validator: Validator().validatorEmail,
    ),
    SizedBox(height: 20.h),
    Obx(
      () => CustomTextfield.textFieldLarge(
        prefixicon: Image.asset(AssetConstant.iconLock, width: 20.w),
        suffixicon: GestureDetector(
          onTap: () {
            controller.handleObsecure();
          },
          child: Image.asset(AssetConstant.iconEye, width: 20.w),
        ),
        label: RegisterConstant.passwordlabel,
        hintText: RegisterConstant.passwordHint,
        controller: controller.passwordController,
        isObsecureText: controller.isObsecureText.value,
        maxLines: 1,
        keyBoardType: TextInputType.visiblePassword,
        enabled: true,
        validator: Validator().validatorPassword,
      ),
    ),
    SizedBox(height: 20.h),
    Obx(
      () => CustomTextfield.textFieldLarge(
        prefixicon: Image.asset(AssetConstant.iconLock, width: 20.w),
        suffixicon: GestureDetector(
          onTap: () {
            controller.handleObsecure();
          },
          child: Image.asset(AssetConstant.iconEye, width: 20.w),
        ),
        label: RegisterConstant.confirmPasswordlabel,
        hintText: RegisterConstant.confirmPasswordHint,
        controller: controller.confirmpasswordController,
        isObsecureText: controller.isObsecureText.value,
        maxLines: 1,
        keyBoardType: TextInputType.visiblePassword,
        enabled: true,
        validator: (value) {
          return Validator().validatorConfirmPassword(
            value,
            controller.passwordController.text,
          );
        },
      ),
    ),
  ];
}
