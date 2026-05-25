import 'package:dio/dio.dart';
import 'api_response.dart';
import 'end_points.dart';

class ApiHelper {
  static final ApiHelper _instance = ApiHelper._init();
  factory ApiHelper() => _instance;
  ApiHelper._init();

  Dio _createDio({String? baseUrl}) {
    return Dio(
      BaseOptions(
        baseUrl: baseUrl ?? EndPoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
  }

  Future<ApiResponse> getRequest({
    required String endPoint,
    String? baseUrl,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = true,
  }) async {
    final dio = _createDio(baseUrl: baseUrl);
    final response = await dio.get(
      endPoint,
      queryParameters: queryParameters,
      data: isFormData && data != null ? FormData.fromMap(data) : data,
    );
    return ApiResponse.fromResponse(response);
  }

  Future<ApiResponse> postRequest({
    required String endPoint,
    String? baseUrl,
    Map<String, dynamic>? data,
    bool isFormData = true,
    Map<String, dynamic>? queryParameters,
  }) async {
    final dio = _createDio(baseUrl: baseUrl);
    final response = await dio.post(
      endPoint,
      queryParameters: queryParameters,
      data: isFormData && data != null ? FormData.fromMap(data) : data,
    );
    return ApiResponse.fromResponse(response);
  }
}