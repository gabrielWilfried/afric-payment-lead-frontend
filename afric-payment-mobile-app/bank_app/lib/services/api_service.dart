import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../core/constants/app_constants.dart';
import 'auth_service.dart';

class ApiService {
  static final Dio _dio = Dio();
  static bool _isInitialized = false;

  // Initialize API service
  static void initialize() {
    if (_isInitialized) return;

    _dio.options = BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: AppConstants.timeoutDuration,
      receiveTimeout: AppConstants.timeoutDuration,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'X-API-Key': AppConstants.apiKey,
      },
    );

    // Add interceptors
    _dio.interceptors.add(_AuthInterceptor());
    _dio.interceptors.add(_ErrorInterceptor());
    _dio.interceptors.add(_LoggingInterceptor());

    _isInitialized = true;
  }

  // Check network connectivity
  static Future<bool> isConnected() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  // GET request
  static Future<ApiResponse<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic>)? fromJson,
  }) async {
    try {
      if (!await isConnected()) {
        return ApiResponse.failure(AppConstants.networkErrorMessage);
      }

      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );

      return _handleResponse<T>(response, fromJson);
    } catch (e) {
      return _handleError<T>(e);
    }
  }

  // POST request
  static Future<ApiResponse<T>> post<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic>)? fromJson,
  }) async {
    try {
      if (!await isConnected()) {
        return ApiResponse.failure(AppConstants.networkErrorMessage);
      }

      final response = await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );

      return _handleResponse<T>(response, fromJson);
    } catch (e) {
      return _handleError<T>(e);
    }
  }

  // PUT request
  static Future<ApiResponse<T>> put<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic>)? fromJson,
  }) async {
    try {
      if (!await isConnected()) {
        return ApiResponse.failure(AppConstants.networkErrorMessage);
      }

      final response = await _dio.put(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );

      return _handleResponse<T>(response, fromJson);
    } catch (e) {
      return _handleError<T>(e);
    }
  }

  // DELETE request
  static Future<ApiResponse<T>> delete<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic>)? fromJson,
  }) async {
    try {
      if (!await isConnected()) {
        return ApiResponse.failure(AppConstants.networkErrorMessage);
      }

      final response = await _dio.delete(
        endpoint,
        queryParameters: queryParameters,
      );

      return _handleResponse<T>(response, fromJson);
    } catch (e) {
      return _handleError<T>(e);
    }
  }

  // Handle successful response
  static ApiResponse<T> _handleResponse<T>(
    Response response,
    T Function(Map<String, dynamic>)? fromJson,
  ) {
    if (response.statusCode! >= 200 && response.statusCode! < 300) {
      if (fromJson != null && response.data != null) {
        try {
          final data = fromJson(response.data);
          return ApiResponse.success(data);
        } catch (e) {
          return ApiResponse.failure('Failed to parse response data');
        }
      }
      return ApiResponse.success(response.data);
    } else {
      return ApiResponse.failure(
        response.data?['message'] ?? AppConstants.serverErrorMessage,
      );
    }
  }

  // Handle errors
  static ApiResponse<T> _handleError<T>(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          return ApiResponse.failure('Request timeout. Please try again.');
        
        case DioExceptionType.connectionError:
          return ApiResponse.failure(AppConstants.networkErrorMessage);
        
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          if (statusCode == 401) {
            // Token expired, logout user
            AuthService.logout();
            return ApiResponse.failure(AppConstants.authErrorMessage);
          } else if (statusCode == 403) {
            return ApiResponse.failure('Access forbidden');
          } else if (statusCode! >= 500) {
            return ApiResponse.failure(AppConstants.serverErrorMessage);
          }
          return ApiResponse.failure(
            error.response?.data?['message'] ?? 'Request failed',
          );
        
        default:
          return ApiResponse.failure('An unexpected error occurred');
      }
    }
    
    return ApiResponse.failure('An unexpected error occurred');
  }
}

// Auth Interceptor
class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = AuthService.authToken;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}

// Error Interceptor
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Log error details
    print('API Error: ${err.message}');
    print('Endpoint: ${err.requestOptions.uri}');
    print('Status Code: ${err.response?.statusCode}');
    
    handler.next(err);
  }
}

// Logging Interceptor
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('API Request: ${options.method} ${options.uri}');
    if (options.data != null) {
      print('Request Data: ${options.data}');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('API Response: ${response.statusCode} ${response.requestOptions.uri}');
    handler.next(response);
  }
}

// API Response wrapper
class ApiResponse<T> {
  final bool isSuccess;
  final T? data;
  final String? error;
  final int? statusCode;

  ApiResponse._({
    required this.isSuccess,
    this.data,
    this.error,
    this.statusCode,
  });

  factory ApiResponse.success(T data) => ApiResponse._(
        isSuccess: true,
        data: data,
      );

  factory ApiResponse.failure(String error, [int? statusCode]) => ApiResponse._(
        isSuccess: false,
        error: error,
        statusCode: statusCode,
      );
}
