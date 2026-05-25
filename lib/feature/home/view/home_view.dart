import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newsapp/feature/home/view/widgets/article_card_item.dart';
import 'package:newsapp/feature/home/view/widgets/most_popular_item.dart';

import '../../../core/utils/app_paddings.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/list_shimmer.dart';
import '../../weather/data/cubit/weather_cubit.dart';
import '../../weather/data/cubit/weather_state.dart';
import 'cubit/home_cubit.dart';
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeCubit()..fetchPopularityNews(),
        ),
        BlocProvider(
          create: (context) =>
          WeatherCubit()..getWeather(30.5877893, 31.4798788),
        ),
      ],
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: BlocBuilder<WeatherCubit, WeatherState>(
            builder: (context, state) {
              if (state is WeatherLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is WeatherFailure) {
                return Center(child: Text(state.errorMessage));
              }
              if (state is WeatherSuccess) {
                return CustomAppBar(weather: state.weatherModel);
              }
              return const SizedBox.shrink();
            },
          ),
        ),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: 24.h)),
                SliverToBoxAdapter(child: ArticleCardItem()),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: AppPaddings.horizontal32vertical8,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Most Popular',
                          style: AppStyle.semiBold24,
                        ),
                        Text(
                          'See More',
                          style: AppStyle.semiBold16,
                        ),
                      ],
                    ),
                  ),
                ),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoading) {
                      return SliverToBoxAdapter(child: ListShimmerh());
                    } else if (state is HomeFailure) {
                      return SliverToBoxAdapter(
                        child: Center(child: Text(state.errorMessage)),
                      );
                    } else if (state is HomeSuccess) {
                      return SliverToBoxAdapter(
                        child: MostPopularItem(
                          articles: state.articles.articles!,
                        ),
                      );
                    } else {
                      return const SliverToBoxAdapter(child: SizedBox());
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}