import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:newsapp/feature/explor/view/widgets/article_card.dart';
import 'package:newsapp/feature/explor/view/widgets/category_list.dart';
import 'package:newsapp/feature/explor/view/widgets/explor_item.dart';

import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_paddings.dart';
import '../../../core/utils/app_router.dart';
import '../../../core/utils/app_style.dart';
import '../../../core/widgets/custom_svg.dart';
import '../../../core/widgets/list_shimmer.dart';
import '../cubit/news_cubit.dart';
import '../cubit/news_state.dart';

class ExplorView extends StatelessWidget {
  const ExplorView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewsCubit()..fetchNewsByCategory('science'),
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: AppPaddings.horizontal32vertical8,
            child: Text('Explore', style: AppStyle.semiBold32),
          ),
          actions: [
            Padding(
              padding: AppPaddings.horizontal32,
              child: IconButton(
                onPressed: () {
                  GoRouter.of(context).push(AppRouter.searchView);
                },
                icon: CustomSvg(icon: Assets.assetsImagesIconsSearch),
              ),
            ),
          ],
          toolbarHeight: 110.h,
        ),
        body: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: CategoryList()),

            BlocBuilder<NewsCubit, NewsState>(
              builder: (context, state) {
                if (state is NewsLoading) {
                  return const SliverToBoxAdapter(child: ListShimmer());
                } else if (state is NewsFailure) {
                  return SliverToBoxAdapter(
                    child: Center(child: Text(state.errorMessage)),
                  );
                } else if (state is NewsSuccess) {
                  return SliverList(
                    delegate: SliverChildListDelegate([
                      SizedBox(height: 18.h),
                      ArticleExplorCard(
                        article: state.articles.articles!.first,
                      ),
                      SizedBox(height: 24.h),
                      ExplorItem(articles: state.articles.articles!.sublist(1)),
                    ]),
                  );
                } else {
                  return const SliverToBoxAdapter(child: SizedBox());
                }
              },
            ),
          ],
        ),
      ),
    );
  }}