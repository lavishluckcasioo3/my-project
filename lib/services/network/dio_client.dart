import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:cookie_jar/cookie_jar.dart';
import '../../core/constants/api_constants.dart';

class DioClient {
  late Dio _dio;
  late CookieJar _cookieJar;
  String? _baseUrl;

  DioClient._internal();
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;

  void initialize({required String baseUrl}) {
    _baseUrl = baseUrl;
    _cookieJar = CookieJar();
    _dio = Dio(BaseOptions(
      baseUrl: 'http://$baseUrl',
      connectTimeout: const Duration(milliseconds: ApiConstants.connectionTimeout),
      receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeout),
      sendTimeout: const Duration(milliseconds: ApiConstants.sendTimeout),
      headers: ApiConstants.defaultHeaders,
      followRedirects: true,
      validateStatus: (status) => status != null && status < 500,
    ));
    _dio.interceptors.add(CookieManager(_cookieJar));
  }

  Dio get dio => _dio;
  CookieJar get cookieJar => _cookieJar;
  String? get baseUrl => _baseUrl;

  void updateBaseUrl(String newUrl) {
    _baseUrl = newUrl;
    _dio.options.baseUrl = 'http://$newUrl';
  }

  Future<void> clearCookies() async => _cookieJar.deleteAll();

  Future<Response> get(String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    Options? options,
  }) async {
    return await _dio.get(path, queryParameters: queryParameters, options: options ?? Options(headers: headers));
  }

  Future<Response> post(String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    Options? options,
  }) async {
    return await _dio.post(path, data: data, queryParameters: queryParameters, options: options ?? Options(headers: headers));
  }
}
