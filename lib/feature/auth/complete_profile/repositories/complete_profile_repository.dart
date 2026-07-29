import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:library_mobile/app/data/remote/api_client.dart';
import 'package:library_mobile/app/data/remote/api_endpoints.dart';
import 'package:library_mobile/app/models/base_response_model.dart';
import 'package:library_mobile/feature/auth/complete_profile/models/complete_profile_model.dart';

class CompleteProfileRepository {
  final dio.Dio _dio = Get.find<ApiClient>().dio;

  /// PUT /profile/complete-profile
  /// Updates the authenticated user's name, gender, and optional photo URL.
  Future<BaseResponseModel<CompleteProfileModel>> completeProfile({
    required String name,
    required String gender,
    String? photoUrl,
  }) async {
    try {
      final response = await _dio.put(
        ApiEndpoints.completeProfile,
        data: {'name': name, 'gender': gender, 'photo_profile': photoUrl},
      );

      return BaseResponseModel<CompleteProfileModel>.fromJson(
        response.data,
        (json) => CompleteProfileModel.fromJson(json as Map<String, dynamic>),
      );
    } on dio.DioException catch (e) {
      throw dioHandleError(e);
    }
  }

  /// POST /profile/photo (multipart/form-data)
  /// Uploads a profile photo and returns the hosted URL from the server.
  Future<String> uploadPhotoProfile(File photo) async {
    try {
      final formData = dio.FormData.fromMap({
        'photo_profile': await dio.MultipartFile.fromFile(
          photo.path,
          filename: photo.path.split('/').last,
        ),
      });

      final response = await _dio.post(
        ApiEndpoints.uploadPhotoProfile,
        data: formData,
      );

      final responseData = response.data is Map ? response.data : {'data': {}};
      final data = responseData['data'] is Map ? responseData['data'] : {};
      return (data['photo_profile'] as String?) ?? '';
    } on dio.DioException catch (e) {
      throw dioHandleError(e);
    }
  }
}
