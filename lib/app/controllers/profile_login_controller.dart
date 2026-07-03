import 'package:get/get.dart';
import '../repositories/profile_login_repository.dart';
import '../models/profile_login_model.dart';

class ProfileLoginController extends GetxController {
  final _data = Rxn<ProfileLoginModel>();
  final _isLoading = false.obs;
  final _errorMessage = ''.obs;

  ProfileLoginModel? get data => _data.value;
  bool get isLoading => _isLoading.value;
  String get errorMessage => _errorMessage.value;

  final ProfileLoginRepository _repository = Get.find();

  Future<void> fetchProfile() async {
    _isLoading.value = true;
    _errorMessage.value = '';
    try {
      final result = await _repository.getLoginUser();
      if (result.isSuccess && result.data != null) {
        _data.value = result.data;
      } else {
        _errorMessage.value = result.message;
        throw result.message;
      }
    } catch (e) {
      _errorMessage.value = e.toString();
      rethrow;
    } finally {
      _isLoading.value = false;
    }
  }
}
