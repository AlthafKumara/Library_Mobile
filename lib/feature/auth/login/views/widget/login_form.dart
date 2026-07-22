import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../app/constants/assets_constant.dart';
import '../../../../../app/styles/app_colour.dart';
import '../../../../../app/styles/app_text_style.dart';
import '../../../../../app/utils/functions/validator.dart';
import '../../../../../app/widgets/custom_button_large.dart';
import '../../../../../app/widgets/custom_textfield.dart';
import '../../constant/login_contstant.dart';
import '../../controllers/login_controller.dart';

class LoginForm extends StatelessWidget {
  final LoginController c;
  const LoginForm({super.key, required this.c});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 40.h, horizontal: 16.w),
        child: Form(
          key: c.loginKey,
          child: ListView(
            children: [
              _headerFormSection(),
              SizedBox(height: 32.h),
              ..._textFieldSection(c),
              SizedBox(height: 40.h),
              _forgotPasswordSection(),
              SizedBox(height: 24.h),
              CustomButtonLarge.primarylarge(
                text: LoginContstant.loginbutton,
                onPressed: () {
                  c.handleLogin();
                },
              ),
              SizedBox(height: 16.h),

              CustomButtonLarge.outlinelarge(
                prefixicon: Image.asset(AssetConstant.picGoogle, width: 20.w),
                text: LoginContstant.loginGoogle,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _headerFormSection() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LoginContstant.logintitle,
            style: AppTextStyle.heading3(
              color: AppColor.neutral900,
              fontWeight: AppTextStyle.bold,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            LoginContstant.logindescription,
            style: AppTextStyle.description2(
              color: AppColor.neutral400,
              fontWeight: AppTextStyle.medium,
            ),
          ),
        ],
      ),
    ],
  );
}

List<Widget> _textFieldSection(LoginController c) {
  return [
    CustomTextfield.textFieldLarge(
      prefixicon: Image.asset(AssetConstant.iconEmail, width: 20.w),
      label: LoginContstant.labelemail,
      hintText: LoginContstant.hintemail,
      controller: c.emailController,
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
            c.handleObsecure();
          },
          child: Image.asset(AssetConstant.iconEye, width: 20.w),
        ),
        label: LoginContstant.labelpassword,
        hintText: LoginContstant.hintpassword,
        controller: c.passwordController,
        isObsecureText: c.isObsecureText.value,
        maxLines: 1,
        keyBoardType: TextInputType.visiblePassword,
        enabled: true,
        validator: Validator().validatorPassword,
      ),
    ),
  ];
}

Widget _forgotPasswordSection() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        LoginContstant.forgotPassword,
        style: AppTextStyle.body2(
          color: AppColor.neutral400,
          fontWeight: AppTextStyle.medium,
        ),
      ),
      Text(
        LoginContstant.resetPassword,
        style: AppTextStyle.body2(
          color: AppColor.primary500,
          fontWeight: AppTextStyle.bold,
        ),
      ),
    ],
  );
}
