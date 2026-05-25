import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:newsapp/core/utils/app_router.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_paddings.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/widgets/custom_app_bar.dart';
import'package:newsapp/core/widgets/custom_elevated_botton.dart';
import '../../../core/widgets/custom_svg.dart';
import '../data/cubit/weather_cubit.dart';
import '../data/cubit/weather_state.dart';
import '../data/model/weather_model.dart';

class WeatherView extends StatelessWidget {
  const WeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit()..getWeather(30.5877893, 31.4798788),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(110.h),
          child: SafeArea(
            child: Container(
              height: 110.h,
              width: MediaQuery.of(context).size.width,
              color: AppColors.lavender,
              child: BlocBuilder<WeatherCubit, WeatherState>(
                builder: (context, state) {
                  if (state is WeatherSuccess) {
                    return CustomAppBar(weather: state.weatherModel);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: BlocBuilder<WeatherCubit, WeatherState>(
            builder: (context, state) {
              if (state is WeatherLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is WeatherFailure) {
                return Center(child: Text(state.errorMessage));
              } else if (state is WeatherSuccess) {
                final weather = state.weatherModel;
                return Padding(
                  padding: AppPaddings.horizontal24vertical16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${weather.name}-${weather.sys?.country}',
                        style: AppStyle.medium32,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${weather.main?.temp?.toStringAsFixed(1) ?? '--'}°',
                            style: AppStyle.bold48,
                          ),
                          const CustomSvg(icon: Assets.assetsImagesSun),
                        ],
                      ),
                      Text(
                        '${weather.weather?.isNotEmpty == true ? weather.weather!.first.main : ''}-${weather.weather?.isNotEmpty == true ? weather.weather!.first.description : ''}',
                        style: AppStyle.medium32,
                      ),
                      Text(
                        weather.weather?.isNotEmpty == true
                            ? weather.weather!.first.description ?? ''
                            : 'Feels like ${weather.main?.feelsLike?.toStringAsFixed(1) ?? '--'} °C',
                        style: AppStyle.semiBold16.copyWith(
                          color: AppColors.graniteGray,
                        ),
                      ),
                      SizedBox(height: 45.h),
                      UnitsSection(weatherModel: weather),
                      SizedBox(height: 82.h),
                      Center(
                        child: CustomElevatedButton(
                          text: 'Change Location',
                          onPressed: () {
                             GoRouter.of(context).go(AppRouter.searchView);
                          },
                          icon: Assets.assetsImagesIconsLocation,
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }
}

class UnitsSection extends StatelessWidget {
  const UnitsSection({super.key, this.weatherModel});
  final WeatherModel? weatherModel;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: AppPaddings.horizontal32,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                UnitInfo(
                  icon: Assets.assetsImagesIconsFahrenheit,
                  value: '${weatherModel?.main?.temp?.toStringAsFixed(1) ?? '--'}°',
                  title: 'Fahrenheit',
                ),
                UnitInfo(
                  icon: Assets.assetsImagesIconsPressure,
                  value: '${weatherModel?.main?.pressure?.toStringAsFixed(0) ?? '--'} mp/h',
                  title: 'Pressure',
                ),
              ],
            ),
            SizedBox(height: 30.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const UnitInfo(
                  icon: Assets.assetsImagesIconsUVIndex,
                  value: '0.2',
                  title: 'UV Index',
                ),
                UnitInfo(
                  icon: Assets.assetsImagesIconsHumidity,
                  value: '${weatherModel?.main?.humidity?.toStringAsFixed(0) ?? '--'}%',
                  title: 'Humidity',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class UnitInfo extends StatelessWidget {
  const UnitInfo({
    super.key,
    required this.icon,
    required this.value,
    required this.title,
  });

  final String icon;
  final String value;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomSvg(icon: icon),
        SizedBox(width: 10.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: AppStyle.medium16.copyWith(color: AppColors.blue),
            ),
            Text(
              title,
              style: AppStyle.regular12.copyWith(color: AppColors.graniteGray),
            ),
          ],
        ),
      ],
    );
  }
}