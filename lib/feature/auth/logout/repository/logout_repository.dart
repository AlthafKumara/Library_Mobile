import 'package:dio/dio.dart';
import 'package:get/instance_manager.dart';
import 'package:library_mobile/app/data/remote/api_client.dart';
import 'package:library_mobile/app/data/remote/api_endpoints.dart';
import 'package:library_mobile/app/models/base_response_model.dart';

class LogoutRepository {
  final Dio _dio = Get.find<ApiClient>().dio;

  Future<BaseResponseModel> logout() async {
    try {
      final response = await _dio.post(ApiEndpoints.logout);

      final data = BaseResponseModel.fromJson(response.data, null);

      return data;
    } on DioException catch (e) {
      throw dioHandleError(e);
    }
  }
}
