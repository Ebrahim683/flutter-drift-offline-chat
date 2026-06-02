import 'package:dio/dio.dart';
import 'package:flutter_drift_db/core/services/storage/provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider<Dio>((ref) {
  final localStorage = ref.watch(localStorageProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://10.0.2.2:3000',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      contentType: 'application/json',
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final activeUserName = localStorage.getActiveUserName();
        final token = activeUserName != null ? localStorage.getToken(activeUserName) : null;

        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }

        return handler.next(options);
      },
    ),
  );

  dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

  return dio;
});

class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}

class ApiService {
  final Dio _dio;

  ApiService(this._dio);

  Future<dynamic> post<T>(String path, {dynamic data}) async {
    try {
      final response = await _dio.post(path, data: data);
      return response.data;
    } on DioException catch (e) {
      throw ApiException(_handleDioError(e));
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  Future<dynamic> get<T>(String path, {dynamic data}) async {
    try {
      final response = await _dio.get(path, data: data);
      return response.data;
    } on DioException catch (e) {
      throw ApiException(_handleDioError(e));
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  String _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timed out. Please check if the server is running and accessible.';
      case DioExceptionType.sendTimeout:
        return 'Request timeout. Please check your connection and try again.';
      case DioExceptionType.receiveTimeout:
        return 'Server response timeout. The server took too long to respond.';
      case DioExceptionType.badCertificate:
        return 'Security certificate validation failed.';
      case DioExceptionType.badResponse:
        final responseData = error.response?.data;
        if (responseData is Map && responseData.containsKey('message')) {
          return responseData['message'].toString();
        } else if (responseData is Map && responseData.containsKey('error')) {
          return responseData['error'].toString();
        }
        final statusCode = error.response?.statusCode;
        if (statusCode == 400) {
          return 'Bad request. Please verify your input parameters.';
        }
        if (statusCode == 401) {
          return 'Unauthorized access. Please login again.';
        }
        if (statusCode == 403) return 'Access denied (Forbidden).';
        if (statusCode == 404) {
          return 'Requested service or resource not found.';
        }
        if (statusCode == 500) {
          return 'Internal server error. Please try again later.';
        }
        return 'Server error ($statusCode). Please try again.';
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.connectionError:
        return 'Failed to connect to the server. Please check your internet connection.';
      case DioExceptionType.unknown:
        final errorMsg = error.message ?? '';
        if (errorMsg.contains('SocketException')) {
          return 'No internet connection or server is unreachable.';
        }
        return 'An unexpected network error occurred: $errorMsg';
    }
  }
}

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(ref.watch(dioProvider));
});
