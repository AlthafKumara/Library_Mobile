import 'package:get/get.dart';

import '../models/profile_login_model.dart';
import '../repositories/profile_login_repository.dart';

class ProfileLoginController extends GetxController {
  final data = Rxn<ProfileLoginModel>();
  final isloading = false.obs;
  final errormessage = ''.obs;

  final ProfileLoginRepository _repository = Get.find();

  Future<void> fetchProfile() async {
    isloading.value = true;
    errormessage.value = '';
    data.value = null;
    try {
      final result = await _repository.getLoginUser();
      if (result.isSuccess && result.data != null) {
        data.value = result.data;
      } else {
        // Profile not found or not yet completed — keep data null
        errormessage.value = result.message;
      }
    } catch (e) {
      errormessage.value = e.toString();
      rethrow; // Re-throw only for unexpected errors (network, 401, etc.)
    } finally {
      isloading.value = false;
    }
  }
}
