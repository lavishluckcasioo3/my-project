import 'package:dio/dio.dart';
import 'dio_client.dart';

enum RequestStatus {
  success,
  error,
  timeout,
  unauthorized,
  notFound,
}

class ApiResponse<T> {
  final RequestStatus status;
  final T? data;
  final String? message;
  final int? statusCode;

  ApiResponse({
    required this.status,
    this.data,
    this.message,
    this.statusCode,
  });

  bool get isSuccess => status == RequestStatus.success;
  bool get isError => status != RequestStatus.success;
}

class RequestHandler {
  final DioClient _client = DioClient();

  /// Handle GET request with error handling
  Future<ApiResponse<Response>> handleGet(
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _client.get(
        path,
        queryParameters: queryParams,
        headers: headers,
      );
      return _processResponse(response);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse(
        status: RequestStatus.error,
        message: e.toString(),
      );
    }
  }

  /// Handle POST request with error handling
  Future<ApiResponse<Response>> handlePost(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParams,
    Map<String, String>? headers,
    Options? options,
  }) async {
    try {
      final response = await _client.post(
        path,
        data: data,
        queryParameters: queryParams,
        headers: headers,
        options: options,
      );
      return _processResponse(response);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse(
        status: RequestStatus.error,
        message: e.toString(),
      );
    }
  }

  /// Process response and determine status
  ApiResponse<Response> _processResponse(Response response) {
    final statusCode = response.statusCode ?? 0;

    if (statusCode >= 200 && statusCode < 300) {
      return ApiResponse(
        status: RequestStatus.success,
        data: response,
        statusCode: statusCode,
      );
    } else if (statusCode == 401 || statusCode == 403) {
      return ApiResponse(
        status: RequestStatus.unauthorized,
        message: 'Authentication failed',
        statusCode: statusCode,
      );
    } else if (statusCode == 404) {
      return ApiResponse(
        status: RequestStatus.notFound,
        message: 'Resource not found',
        statusCode: statusCode,
      );
    } else {
      return ApiResponse(
        status: RequestStatus.error,
        message: 'Request failed with status: $statusCode',
        statusCode: statusCode,
      );
    }
  }

  /// Handle Dio-specific errors
  ApiResponse<Response> _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiResponse(
          status: RequestStatus.timeout,
          message: 'Connection timeout. Router may be unreachable.',
        );
      case DioExceptionType.connectionError:
        return ApiResponse(
          status: RequestStatus.error,
          message: 'Cannot connect to router. Check WiFi connection.',
        );
      default:
        return ApiResponse(
          status: RequestStatus.error,
          message: e.message ?? 'Unknown error occurred',
        );
    }
  }
}
