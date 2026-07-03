import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:library_mobile/app/data/remote/api_client.dart';
import 'package:library_mobile/app/data/remote/api_endpoints.dart';
import 'package:library_mobile/app/models/base_response_model.dart';
import 'package:library_mobile/app/models/profile_login_model.dart';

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
