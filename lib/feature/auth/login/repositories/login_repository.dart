import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../../../app/data/remote/api_client.dart';
import '../../../../app/data/remote/api_endpoints.dart';
import '../../../../app/models/base_response_model.dart';
import '../models/login_model.dart';

class LoginRepository {
  final Dio _dio = Get.find<ApiClient>().dio;

  Future<BaseResponseModel<LoginModel>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );

      final data = BaseResponseModel<LoginModel>.fromJson(
        response.data,
        (json) => LoginModel.fromJson(json as Map<String, dynamic>),
      );

      return data;
    } on DioException catch (e) {
      throw dioHandleError(e);
    }
  }
}
