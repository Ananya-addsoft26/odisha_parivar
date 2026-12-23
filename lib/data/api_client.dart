import 'package:dio/dio.dart';

import 'api_response.dart';

/// Data access client wrapping Dio HTTP requests into typed [ApiResponse] objects.
class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  Future<ApiResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? decoder,
  }) async {
    return _execute<T>(
      () => _dio.get<dynamic>(path, queryParameters: queryParameters),
      decoder: decoder,
    );
  }

  Future<ApiResponse<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? decoder,
  }) async {
    return _execute<T>(
      () => _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
      ),
      decoder: decoder,
    );
  }

  Future<ApiResponse<T>> put<T>(
    String path, {
    dynamic data,
    T Function(dynamic json)? decoder,
  }) async {
    return _execute<T>(
      () => _dio.put<dynamic>(path, data: data),
      decoder: decoder,
    );
  }

  Future<ApiResponse<T>> delete<T>(
    String path, {
    dynamic data,
    T Function(dynamic json)? decoder,
  }) async {
    return _execute<T>(
      () => _dio.delete<dynamic>(path, data: data),
      decoder: decoder,
    );
  }

  Future<ApiResponse<T>> _execute<T>(
    Future<Response<dynamic>> Function() request, {
    T Function(dynamic json)? decoder,
  }) async {
    final response = await request();
    final statusCode = response.statusCode ?? 200;
    final body = response.data;

    final dynamic payload =
        body is Map<String, dynamic> && body.containsKey('data')
            ? body['data']
            : body;
    final String? message =
        body is Map<String, dynamic> ? body['message'] as String? : null;

    return ApiResponse<T>.success(
      data: decoder != null ? decoder(payload) : payload as T?,
      message: message,
      statusCode: statusCode,
    );
  }
}
