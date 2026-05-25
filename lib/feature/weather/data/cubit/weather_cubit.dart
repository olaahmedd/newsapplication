import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/feature/weather/data/cubit/weather_state.dart';
import '../model/weather_model.dart';
import '../repo/weather_repo.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(WeatherInitial());

  static WeatherModel? cachedWeather;

  Future<void> getWeather(double lat, double lon) async {
    if (cachedWeather != null) {
      emit(WeatherSuccess(cachedWeather!));
      return;
    }

    emit(WeatherLoading());
    try {
      final repo = WeatherRepo();
      final result = await repo.getWeather(lat, lon);
      result.fold(
            (failure) => emit(WeatherFailure(failure)),
            (weatherData) {
          cachedWeather = weatherData;
          emit(WeatherSuccess(weatherData));
        },
      );
    } catch (e) {
      emit(WeatherFailure(e.toString()));
    }
  }
}