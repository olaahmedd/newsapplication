import 'dart:developer' show log;
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/end_points.dart';
import '../model/weather_model.dart';

class WeatherRepo {
  Future<Either<String, WeatherModel>> getWeather(
      double lat,
      double lon,
      ) async {
    try {
      final apiHelper = ApiHelper();
      final response = await apiHelper.getRequest(
        baseUrl: EndPoints.weatherBaseUrl,
        endPoint: EndPoints.weather,
        queryParameters: <String, dynamic>{
          'lat': lat,
          'lon': lon,
          'units': 'metric',
          'appid': '39ef56aa87e0f9d833e66cd9111de959',
        },
        isFormData: false,
      );

      log('Weather response data: ${response.data}');
      log('Weather response statusCode: ${response.statusCode}');
      log('Weather response message: ${response.message}');

      if (response.status) {
        final model = WeatherModel.fromJson(
          (response.data as Map).cast<String, dynamic>(),
        );
        return Right(model);
      } else {
        return Left(
          response.message.isEmpty ? 'Failed to load weather' : response.message,
        );
      }
    } on DioException catch (e) {
      log('DioException: $e');
      final body = e.response?.data;
      if (body is Map && body['message'] != null) {
        return Left(body['message'].toString());
      }
      return const Left('Network error');
    } catch (e) {
      log('WeatherRepo error: $e');
      return Left(e.toString());
    }
  }
}