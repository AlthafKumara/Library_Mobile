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
    try {
      final result = await _repository.getLoginUser();
      if (result.isSuccess && result.data != null) {
        data.value = result.data;
      } else {
        errormessage.value = result.message;
        throw result.message;
      }
    } catch (e) {
      errormessage.value = e.toString();
      rethrow;
    } finally {
      isloading.value = false;
    }
  }
}
