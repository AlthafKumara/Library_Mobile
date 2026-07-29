import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_mobile/app/constants/assets_constant.dart';
import 'package:library_mobile/app/styles/app_colour.dart';
import 'package:library_mobile/app/styles/app_text_style.dart';
import 'package:library_mobile/app/utils/functions/validator.dart';
import 'package:library_mobile/app/widgets/custom_textfield.dart';
import 'package:library_mobile/feature/auth/complete_profile/constant/complete_profile_constant.dart';
import 'package:library_mobile/feature/auth/complete_profile/controllers/complete_profile_controller.dart';

class CompleteProfileForm extends StatelessWidget {
  final CompleteProfileController controller;
  const CompleteProfileForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.completeprofilekey,
      child: ListView(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    CompleteProfile.title,
                    style: AppTextStyle.heading3(
                      color: AppColor.neutral900,
                      fontWeight: AppTextStyle.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    CompleteProfile.description,
                    style: AppTextStyle.description2(
                      color: AppColor.neutral400,
                      fontWeight: AppTextStyle.medium,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),
              Obx(() {
                final photo = controller.selectedImage.value;

                return SizedBox(
                  width: 80.w,
                  height: 80.w,
                  child: CircleAvatar(
                    backgroundColor: AppColor.neutral250,
                    backgroundImage: photo != null ? FileImage(photo) : null,
                    child: photo == null
                        ? Icon(
                            Icons.person,
                            size: 40.sp,
                            color: AppColor.neutral100,
                          )
                        : null,
                  ),
                );
              }),
              SizedBox(height: 8.h),
              TextButton(
                onPressed: () {
                  controller.pickImage();
                },
                child: Text(
                  CompleteProfile.changePhoto,
                  style: AppTextStyle.body2(
                    fontWeight: AppTextStyle.semiBold,
                    color: AppColor.primary500,
                  ),
                ),
              ),
              SizedBox(height: 28.h),
              CustomTextfield.textFieldLarge(
                label: CompleteProfile.nameLabel,
                hintText: CompleteProfile.nameHint,
                controller: controller.nameController,
                isObsecureText: false,
                maxLines: 1,
                keyBoardType: TextInputType.name,
                enabled: true,
                validator: Validator().validatorName,
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    CompleteProfile.genderLabel,
                    style: AppTextStyle.body2(
                      color: AppColor.neutral900,
                      fontWeight: AppTextStyle.medium,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Obx(
                      () => genderOption(
                        image: AssetConstant.picMale,
                        label: CompleteProfile.male,
                        value: CompleteProfile.male,
                        selected:
                            controller.gender.value == CompleteProfile.male,
                        onSelect: (v) => controller.gender.value = v,
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Obx(
                      () => genderOption(
                        image: AssetConstant.picFemale,
                        label: CompleteProfile.female,
                        value: CompleteProfile.female,
                        selected:
                            controller.gender.value == CompleteProfile.female,
                        onSelect: (v) => controller.gender.value = v,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Renders a selectable gender card with an image and label.
Widget genderOption({
  required String image,
  required String label,
  required String value,
  required bool selected,
  required void Function(String) onSelect,
}) {
  return GestureDetector(
    onTap: () => onSelect(value),
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        color: selected ? AppColor.primary500 : AppColor.neutral100,
        border: Border.all(
          color: selected ? AppColor.primary500 : AppColor.neutral250,
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Image.asset(image, width: 48.w, height: 48.w),
          SizedBox(height: 6.h),
          Text(
            label,
            style: AppTextStyle.body2(
              fontWeight: AppTextStyle.semiBold,
              color: selected ? AppColor.neutral100 : AppColor.neutral900,
            ),
          ),
        ],
      ),
    ),
  );
}

