import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../local/secure_storage.dart';
import '../../config/app_config.dart';
import '../../routes/app_routes.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: "${AppConfig.baseUrl}/api/v1",
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Accept': 'application/json'},
      ),
    );
    _dio.interceptors.add(AuthInterceptor());
    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(responseBody: true));
    }
  }

  Dio get dio => _dio;
}

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await Get.find<SecureStorageService>().getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      if (!err.requestOptions.path.contains('login')) {
        Get.offAllNamed(AppRoutes.login);
      }
    }
    handler.next(err);
  }
}

String dioHandleError(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
      return 'Connection timed out.';
    case DioExceptionType.receiveTimeout:
      return 'Server took too long to respond.';
    case DioExceptionType.badResponse:
      return e.response?.data['message'] ?? 'Server error.';
    default:
      return 'Unexpected error occurred.';
  }
}
