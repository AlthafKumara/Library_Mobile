// lib/feature/auth/register/repositories/register_repository.dart

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:library_mobile/app/data/remote/api_client.dart';
import 'package:library_mobile/app/data/remote/api_endpoints.dart';
import 'package:library_mobile/app/models/base_response_model.dart';
import 'package:library_mobile/feature/auth/register/models/register_model.dart';

class RegisterRepository {
  final Dio _dio = Get.find<ApiClient>().dio;

  Future<BaseResponseModel<RegisterModel>> register(
    String email,
    String password,
    String confirmPassword,
  ) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.register,
        data: {
          'email': email,
          'password': password,
          'confirmPassword': confirmPassword,
        },
      );

      return BaseResponseModel<RegisterModel>.fromJson(
        response.data,
        (json) => RegisterModel.fromJson(json as Map<String, dynamic>),
      );
    } on DioException catch (e) {
      throw dioHandleError(e);
    }
  }
}
