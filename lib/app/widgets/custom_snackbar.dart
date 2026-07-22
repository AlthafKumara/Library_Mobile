import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../styles/app_colour.dart';

class CustomSnackbar {
  CustomSnackbar._();

  static void succesSnackbar(String message) {
    Get.snackbar(
      animationDuration: Duration(milliseconds: 300),
      duration: Duration(seconds: 2),
      snackPosition: SnackPosition.TOP,
      borderRadius: 10.r,
      snackStyle: SnackStyle.FLOATING,

      "Success",
      message,

      backgroundColor: AppColor.success500,
      colorText: AppColor.neutral100,
    );
  }

  static void failedSnackbar(String message) {
    Get.snackbar(
      animationDuration: Duration(milliseconds: 300),
      duration: Duration(seconds: 2),
      snackPosition: SnackPosition.TOP,
      borderRadius: 10.r,
      snackStyle: SnackStyle.FLOATING,
      "Failed",
      message,
      backgroundColor: AppColor.danger600,
      colorText: AppColor.neutral100,
    );
  }
}
