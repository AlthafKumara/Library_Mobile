import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../data/remote/api_client.dart';
import '../data/remote/api_endpoints.dart';
import '../models/base_response_model.dart';
import '../models/profile_login_model.dart';

class ProfileLoginRepository {
  final Dio _dio = Get.find<ApiClient>().dio;

  Future<BaseResponseModel<ProfileLoginModel>> getLoginUser() async {
    try {
      final response = await _dio.get(ApiEndpoints.profile);

      final data = BaseResponseModel<ProfileLoginModel>.fromJson(
        response.data,
        (json) => ProfileLoginModel.fromJson(json as Map<String, dynamic>),
      );

      return data;
    } on DioException catch (e) {
      throw dioHandleError(e);
    }
  }
}
