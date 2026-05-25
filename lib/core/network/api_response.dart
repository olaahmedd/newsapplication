import 'package:dio/dio.dart';

class ApiResponse {
  final bool status;
  final int statusCode;
  final dynamic data;
  final String message;

  ApiResponse({
    required this.status,
    required this.statusCode,
    this.data,
    required this.message,
  });

  factory ApiResponse.fromResponse(Response response) {
    final dynamic body = response.data;
    bool statusFlag = false;
    String msg = '';

    if (body is Map && body.containsKey('status')) {
      final dynamic s = body['status'];
      if (s is String) {
        statusFlag = s.toLowerCase() == 'ok';
      } else if (s is bool) {
        statusFlag = s;
      }
      msg = body['message']?.toString() ?? '';
    } else {
      final int code = response.statusCode ?? 500;
      statusFlag = code >= 200 && code < 300;
    }

    return ApiResponse(
      status: statusFlag,
      statusCode: response.statusCode ?? 500,
      data: body,
      message: msg,
    );
  }

  factory ApiResponse.fromError(dynamic error) {
    if (error is DioException) {
      return ApiResponse(
        status: false,
        data: error.response?.data,
        statusCode: error.response?.statusCode ?? 500,
        message: _handleDioError(error),
      );
    } else {
      return ApiResponse(
        status: false,
        statusCode: 500,
        message: 'An error occurred.',
      );
    }
  }

  static String _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout, please try again.';
      case DioExceptionType.sendTimeout:
        return 'Send timeout, please check your internet.';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout, please try again later.';
      case DioExceptionType.badResponse:
        return _handleServerError(error.response);
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.connectionError:
        return 'No internet connection.';
      default:
        return 'Unknown error occurred.';
    }
  }

  static String _handleServerError(Response? response) {
    if (response == null) return 'No response from server.';

    final dynamic body = response.data;
    if (body is Map && body['message'] != null) {
      return body['message'].toString();
    }

    return 'Server error: ${response.statusMessage}';
  }
}