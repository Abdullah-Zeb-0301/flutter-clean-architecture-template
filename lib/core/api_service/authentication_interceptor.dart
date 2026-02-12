import 'package:dio/dio.dart';
import 'package:muebly/core/app_preferences/app_preferences.dart';
import 'package:muebly/core/endpoints/endpoints.dart';
import 'package:muebly/utils/helpers/logger_helper.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._appPreferences, this._dio);

  final AppPreferences _appPreferences;
  final Dio _dio;
  bool _isRefreshing = false;
  Future<String?>? _refreshTokenFuture;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = _appPreferences.getToken();

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      // Skip refresh for the refresh endpoint itself to avoid infinite loop
      final requestPath = err.requestOptions.path;
      if (requestPath.contains('auth/refresh')) {
        AppLogger.warning('Refresh token request failed, logging out user');
        _appPreferences.clearAuthData();
        return handler.next(err);
      }

      final newToken = await _handleTokenRefresh();

      if (newToken != null) {
        AppLogger.info('Token refreshed successfully, retrying request');
        err.requestOptions.headers['Authorization'] = 'Bearer $newToken';

        try {
          final retryResponse = await _dio.fetch<dynamic>(err.requestOptions);
          return handler.resolve(retryResponse);
        } catch (retryError) {
          AppLogger.error('Retry after token refresh failed', retryError);
          return handler.next(err);
        }
      } else {
        AppLogger.warning('Token refresh failed, user needs to re-login');
      }
    }

    return handler.next(err);
  }

  /// Token Refresh Logic with concurrency handling
  Future<String?> _handleTokenRefresh() async {
    if (_isRefreshing) {
      // Wait for ongoing refresh to complete
      return _refreshTokenFuture;
    }

    _isRefreshing = true;
    _refreshTokenFuture = _refreshToken();

    final newToken = await _refreshTokenFuture;
    _isRefreshing = false;
    return newToken;
  }

  /// Actual Token Refresh API Call
  /// Per backend API spec: POST with refreshToken in body
  /// Response: { status: "success", tokens: { accessToken, refreshToken } }
  Future<String?> _refreshToken() async {
    try {
      final refreshToken = _appPreferences.getRefreshToken();
      if (refreshToken == null) {
        AppLogger.warning('No refresh token found, clearing auth data');
        _appPreferences.clearAuthData();
        return null;
      }

      // Backend expects refresh token in request body, not header
      final response = await _dio.post<dynamic>(
        Endpoints.refreshToken,
        data: {'refreshToken': refreshToken},
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;

        // Backend may return tokens in different structures:
        // Option 1: { status: "success", tokens: { accessToken, refreshToken } }
        // Option 2: { status: "success", data: { tokens: { accessToken, refreshToken } } }
        var tokens = data['tokens'] as Map<String, dynamic>?;

        // If tokens not found at top level, check nested structure
        if (tokens == null) {
          final nestedData = data['data'] as Map<String, dynamic>?;
          tokens = nestedData?['tokens'] as Map<String, dynamic>?;
          if (tokens != null) {
            AppLogger.info('Found tokens in nested data structure');
          }
        }

        if (tokens != null) {
          final newAccessToken = tokens['accessToken'] as String?;
          final newRefreshToken = tokens['refreshToken'] as String?;

          if (newAccessToken != null) {
            await _appPreferences.setToken(newAccessToken);

            // Token rotation: ALWAYS update refresh token if a new one is provided
            // This is critical for security - refresh tokens should be rotated on each use
            // Even if backend doesn't rotate, we should save the refresh token if provided
            if (newRefreshToken != null && newRefreshToken.isNotEmpty) {
              await _appPreferences.setRefreshToken(newRefreshToken);
              AppLogger.info('Refresh token saved successfully');
            } else {
              // If no new refresh token provided, keep the existing one
              // This handles cases where backend doesn't rotate refresh tokens
              AppLogger.info(
                'No new refresh token in response - keeping existing refresh token',
              );
            }

            AppLogger.info('Token refresh successful');
            return newAccessToken;
          }
        }

        AppLogger.error(
          'Token refresh response missing tokens. Response structure: ${data.keys.toList()}',
        );
        _appPreferences.clearAuthData();
        return null;
      } else {
        AppLogger.error(
          'Token refresh failed with status: ${response.statusCode}',
        );
        _appPreferences.clearAuthData();
        return null;
      }
    } catch (e, s) {
      AppLogger.error('Token refresh exception:', e, s);
      _appPreferences.clearAuthData();
      return null;
    }
  }
}
