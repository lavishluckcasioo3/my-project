import 'package:dio/dio.dart';
import 'dio_client.dart';

enum RequestStatus { success, error, timeout, unauthorized, notFound }

class ApiResponse<T> {
  final RequestStatus status;
  final T? data;
  final String? message;
  final int? statusCode;

  ApiResponse({required this.status, this.data, this.message, this.statusCode});
  bool get isSuccess => status == RequestStatus.success;
}

class RequestHandler {
  final DioClient _client = DioClient();

  Future<ApiResponse<Response>> handleGet(String path, {Map<String, String>? headers}) async {
    try {
      final response = await _client.get(path, headers: headers);
      return _processResponse(response);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse(status: RequestStatus.error, message: e.toString());
    }
  }

  Future<ApiResponse<Response>> handlePost(String path, {dynamic data, Map<String, String>? headers}) async {
    try {
      final response = await _client.post(path, data: data, headers: headers);
      return _processResponse(response);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse(status: RequestStatus.error, message: e.toString());
    }
  }

  ApiResponse<Response> _processResponse(Response response) {
    final code = response.statusCode ?? 0;
    if (code >= 200 && code < 300) return ApiResponse(status: RequestStatus.success, data: response, statusCode: code);
    if (code == 401 || code == 403) return ApiResponse(status: RequestStatus.unauthorized, message: 'Auth failed', statusCode: code);
    if (code == 404) return ApiResponse(status: RequestStatus.notFound, message: 'Not found', statusCode: code);
    return ApiResponse(status: RequestStatus.error, message: 'Failed: $code', statusCode: code);
  }

  ApiResponse<Response> _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
      return ApiResponse(status: RequestStatus.timeout, message: 'Connection timeout');
    }
    return ApiResponse(status: RequestStatus.error, message: e.message ?? 'Unknown error');
  }
}
