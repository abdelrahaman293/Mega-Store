import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_text_style.dart';
import '../cubits/categories_cubit.dart';
import '../cubits/home_cubit.dart';
import '../widgets/categories_list.dart';
import '../widgets/products_grid.dart';
import '../widgets/products_grid_shimmer.dart';
import '../widgets/search_filter_bar.dart';
import 'categories_shimmer.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: SizedBox(height: 60),
          ),

          const SliverToBoxAdapter(
            child: Text(
              'Discover',
              style: AppTextStyle.title32,
            ),
          ),

          const SliverToBoxAdapter(
            child: SearchFilterBar(),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 16),
          ),

          BlocBuilder<CategoriesCubit, CategoriesState>(
            builder: (context, state) {
              if (state is CategoriesLoading) {
                return const SliverToBoxAdapter(
                  child: CategoriesShimmer(),
                );
              }

              if (state is CategoriesFailure) {
                return SliverToBoxAdapter(
                  child: Text(state.errMessage),
                );
              }

              if (state is CategoriesSuccess) {
                return SliverToBoxAdapter(
                  child: CategoriesList(
                    categories: state.categories,
                    onCategorySelected: (category) {
                     context.read<HomeCubit>().getProductByCategory(category.slug);
                    },
                  ),
                );
              }

              return const SliverToBoxAdapter(
                child: SizedBox.shrink(),
              );
            },
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 24),
          ),

          BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeLoading) {
                return ProductsGridShimmer();
              }

              if (state is HomeFailure) {
                return SliverFillRemaining(
                  child: Center(
                    child: Text(state.errMessage),
                  ),
                );
              }

              if (state is HomeSuccess) {
                return ProductsGrid(
                  products: state.products,
                );
              }

              return const SliverToBoxAdapter(
                child: SizedBox.shrink(),
              );
            },
          ),
        ],
      ),
    );
  }
}