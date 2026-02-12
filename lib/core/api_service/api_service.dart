import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http_parser/http_parser.dart';
import 'package:muebly/core/api_service/app_api_exception.dart';
import 'package:muebly/core/api_service/authentication_interceptor.dart';
import 'package:muebly/core/api_service/log_interceptor.dart';
import 'package:muebly/core/app_preferences/app_preferences.dart';
import 'package:muebly/core/di/injector.dart';
import 'package:muebly/core/endpoints/endpoints.dart';

class ApiService {
  factory ApiService() => _instance;

  ApiService._internal() {
    _dio = Dio(
      BaseOptions(
        // Note: baseUrl is set dynamically via _getFullUrl() to support Remote Config
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.add(AuthInterceptor(_appPreferences, _dio));
    _dio.interceptors.add(LoggingInterceptor());
  }

  static final ApiService _instance = ApiService._internal();

  late final Dio _dio;
  final AppPreferences _appPreferences = Injector.resolve<AppPreferences>();

  /// Get the full URL with dynamic base URL from Remote Config
  String _getFullUrl(String endpoint) {
    return '${Endpoints.baseUrl}/${Endpoints.apiVersion}/$endpoint';
  }

  /// GET Request
  Future<Response<dynamic>> get(
    String endpoint, {
    Map<String, dynamic>? queryParams,
  }) async {
    return _handleRequest(
      () => _dio.get(_getFullUrl(endpoint), queryParameters: queryParams),
    );
  }

  /// POST Request
  Future<Response<dynamic>> post({
    required String endpoint,
    dynamic data,
  }) async {
    return _handleRequest(() => _dio.post(_getFullUrl(endpoint), data: data));
  }

  /// POST Multipart Request
  Future<Response<dynamic>> postMultipart(
    String endpoint, {
    Map<String, dynamic>? data,
    List<File>? files,
    Map<String, File>? fileMap,
    String filesFieldName = 'files',
  }) async {
    final formData = FormData();

    // Add regular data fields
    if (data != null) {
      data.forEach((key, value) {
        if (value != null) {
          formData.fields.add(MapEntry(key, value.toString()));
        }
      });
    }

    // Add list of files (all under same field name)
    if (files != null && files.isNotEmpty) {
      for (final file in files) {
        final filename = file.path.split('/').last;
        final mimeType = _getMimeType(filename);

        formData.files.add(
          MapEntry(
            filesFieldName,
            MultipartFile.fromFileSync(
              file.path,
              filename: filename,
              contentType: MediaType.parse(mimeType),
            ),
          ),
        );
      }
    }

    // Add map of files (each with specific field name)
    if (fileMap != null) {
      for (final entry in fileMap.entries) {
        final key = entry.key;
        final file = entry.value;
        final filename = file.path.split('/').last;
        final mimeType = _getMimeType(filename);

        formData.files.add(
          MapEntry(
            key,
            MultipartFile.fromFileSync(
              file.path,
              filename: filename,
              contentType: MediaType.parse(mimeType),
            ),
          ),
        );
      }
    }

    return _handleRequest(
      () => _dio.post(
        _getFullUrl(endpoint),
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
        ),
      ),
    );
  }

  String _getMimeType(String filename) {
    final extension = filename.toLowerCase().split('.').last;
    switch (extension) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'webp':
        return 'image/webp';
      case 'mp4':
        return 'video/mp4';
      case 'mov':
        return 'video/quicktime';
      case 'avi':
        return 'video/x-msvideo';
      case 'pdf':
        return 'application/pdf';
      default:
        return 'application/octet-stream';
    }
  }

  /// PUT Request
  Future<Response<dynamic>> put(String endpoint, dynamic data) async {
    return _handleRequest(() => _dio.put(_getFullUrl(endpoint), data: data));
  }

  /// PUT Multipart Request
  Future<Response<dynamic>> putMultipart(
    String endpoint, {
    Map<String, dynamic>? data,
    Map<String, File>? files,
  }) async {
    final formData = FormData();

    // Add regular data fields
    if (data != null) {
      data.forEach((key, value) {
        formData.fields.add(MapEntry(key, value.toString()));
      });
    }

    // Add file fields
    if (files != null) {
      for (final entry in files.entries) {
        final key = entry.key;
        final file = entry.value;
        final filename = file.path.split('/').last;

        // Detect MIME type based on file extension
        String? mimeType;
        final extension = filename.toLowerCase().split('.').last;
        switch (extension) {
          case 'jpg':
          case 'jpeg':
            mimeType = 'image/jpeg';
          case 'png':
            mimeType = 'image/png';
          case 'gif':
            mimeType = 'image/gif';
          case 'webp':
            mimeType = 'image/webp';
          case 'pdf':
            mimeType = 'application/pdf';
          default:
            mimeType = 'application/octet-stream';
        }

        formData.files.add(
          MapEntry(
            key,
            MultipartFile.fromFileSync(
              file.path,
              filename: filename,
              contentType: MediaType.parse(mimeType),
            ),
          ),
        );
      }
    }

    return _handleRequest(
      () => _dio.put(
        _getFullUrl(endpoint),
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
        ),
      ),
    );
  }

  /// PATCH Request
  Future<Response<dynamic>> patch(String endpoint, dynamic data) async {
    return _handleRequest(() => _dio.patch(_getFullUrl(endpoint), data: data));
  }

  Future<Response<dynamic>> patchMultipart(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    final formData = FormData.fromMap(data);
    return _handleRequest(
      () => _dio.patch(_getFullUrl(endpoint), data: formData),
    );
  }

  /// DELETE Request
  Future<Response<dynamic>> delete(
    String endpoint, {
    Map<String, dynamic>? queryParams,
  }) async {
    return _handleRequest(
      () => _dio.delete(_getFullUrl(endpoint), data: queryParams),
    );
  }

  /// GET Request to External URL (bypasses baseUrl)
  /// Use this for third-party APIs like Mapbox, Google Maps, etc.
  /// Pass the full URL including protocol (http:// or https://)
  Future<Response<dynamic>> getExternal(
    String fullUrl, {
    Map<String, dynamic>? queryParams,
  }) async {
    return _handleRequest(
      () => _dio.get(
        fullUrl,
        queryParameters: queryParams,
      ),
    );
  }

  /// Handles Requests & Centralized Error Handling
  Future<Response<dynamic>> _handleRequest(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      debugPrint('Unhandled error: $e');
      throw AppApiException('Unexpected error occurred');
    }
  }

  AppApiException _handleDioError(DioException e) {
    var errorMessage = 'An unknown error occurred';
    int? statusCode;

    if (e.response != null) {
      statusCode = e.response?.statusCode;
      final responseData = e.response?.data;

      if (responseData is Map<String, dynamic>) {
        final error = responseData['error'] as Map<String, dynamic>?;
        final serverMessage = error?['message'];
        if (serverMessage is String && serverMessage.isNotEmpty) {
          errorMessage = serverMessage;
        } else {
          // Fallbacks
          switch (statusCode) {
            case 400:
              errorMessage = 'Bad request';
            case 401:
              errorMessage = 'Unauthorized';
            case 403:
              errorMessage = 'Forbidden';
            case 404:
              errorMessage = 'Not found';
            case 500:
              errorMessage = 'Internal server error';
            default:
              errorMessage = 'Unexpected error: ${e.response?.statusMessage}';
          }
        }
      }
    } else {
      errorMessage = e.message ?? 'Network error';
    }

    debugPrint('❌ API Error: $errorMessage');
    throw AppApiException(
      errorMessage,
      statusCode: statusCode,
      responseData: e.response?.data,
    );
  }
}
