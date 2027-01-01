import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'api_constants.dart';
import 'auth_interceptor.dart';
import 'token_manager.dart';

class ApiService {
  final Dio _dio;

  ApiService({Dio? dio, TokenManager? tokenManager})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: ApiEndpoints.apiBaseUrl,
              connectTimeout: const Duration(seconds: 30),
              sendTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(seconds: 30),
              headers: const {
                'Content-Type': 'application/json',
                'Accept': 'application/json',
              },
              // Allow 4xx responses through so repositories can parse structured error payloads manually.
              validateStatus: _validateStatus,
            ),
          ) {
    _dio.interceptors.addAll([
      AuthInterceptor(_dio, tokenManager: tokenManager),
      PrettyDioLogger(
        requestHeader: false,
        requestBody: false,
        responseBody: false,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
      ),
    ]);
  }

  static bool _validateStatus(int? status) => status != null && status < 500;

  Options _buildOptions({
    Map<String, String>? headers,
    String? defaultContentType,
    String? contentType,
  }) => Options(
    headers: defaultContentType == null
        ? headers
        : {'Content-Type': defaultContentType, ...?headers},
    followRedirects: false,
    validateStatus: _validateStatus,
    contentType: contentType,
  );

  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => _dio.get(
    endpoint,
    queryParameters: queryParameters,
    options: _buildOptions(headers: headers),
    cancelToken: cancelToken,
  );

  Future<Response> postRequest(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => _dio.post(
    endpoint,
    data: data,
    queryParameters: queryParameters,
    options: _buildOptions(
      headers: headers,
      defaultContentType: 'application/json',
    ),
    cancelToken: cancelToken,
  );

  Future<Response> postRequestWithFormData(
    String endpoint,
    FormData formData, {
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => _dio.post(
    endpoint,
    data: formData,
    options: _buildOptions(
      headers: headers,
      defaultContentType: 'multipart/form-data',
    ),
    cancelToken: cancelToken,
  );

  Future<Response> postRequestWithUrlEncoded(
    String endpoint,
    Map<String, dynamic> data, {
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => _dio.post(
    endpoint,
    data: data,
    options: _buildOptions(
      headers: headers,
      defaultContentType: 'application/x-www-form-urlencoded',
      contentType: Headers.formUrlEncodedContentType,
    ),
    cancelToken: cancelToken,
  );

  Future<Response> putRequest(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => _dio.put(
    endpoint,
    data: data,
    queryParameters: queryParameters,
    options: _buildOptions(
      headers: headers,
      defaultContentType: 'application/json',
    ),
    cancelToken: cancelToken,
  );

  Future<Response> putRequestWithFormData(
    String endpoint,
    FormData formData, {
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => _dio.put(
    endpoint,
    data: formData,
    options: _buildOptions(
      headers: headers,
      defaultContentType: 'multipart/form-data',
    ),
    cancelToken: cancelToken,
  );

  Future<Response> patchRequest(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => _dio.patch(
    endpoint,
    data: data,
    queryParameters: queryParameters,
    options: _buildOptions(
      headers: headers,
      defaultContentType: 'application/json',
    ),
    cancelToken: cancelToken,
  );

  Future<Response> patchRequestWithUrlEncoded(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => _dio.patch(
    endpoint,
    data: data,
    queryParameters: queryParameters,
    options: _buildOptions(
      headers: headers,
      defaultContentType: 'application/x-www-form-urlencoded',
    ),
    cancelToken: cancelToken,
  );

  Future<Response> patchRequestWithFormData(
    String endpoint,
    FormData formData, {
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => _dio.patch(
    endpoint,
    data: formData,
    options: _buildOptions(
      headers: headers,
      defaultContentType: 'multipart/form-data',
    ),
    cancelToken: cancelToken,
  );

  Future<Response> deleteRequest(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => _dio.delete(
    endpoint,
    data: data,
    queryParameters: queryParameters,
    options: _buildOptions(headers: headers),
    cancelToken: cancelToken,
  );

  Future<Response> downloadFile(
    String endpoint,
    String savePath, {
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) => _dio.download(
    endpoint,
    savePath,
    queryParameters: queryParameters,
    cancelToken: cancelToken,
    onReceiveProgress: onReceiveProgress,
  );

  Future<Response> uploadFile(
    String endpoint,
    String filePath, {
    String fileKey = 'file',
    Map<String, dynamic>? additionalData,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async {
    final formData = FormData.fromMap({
      fileKey: await MultipartFile.fromFile(filePath),
      ...?additionalData,
    });
    return _dio.post(
      endpoint,
      data: formData,
      options: _buildOptions(defaultContentType: 'multipart/form-data'),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
    );
  }
}
