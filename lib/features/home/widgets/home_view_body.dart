import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_text_style.dart';
import '../../../core/widgets/app_state_view.dart';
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
                  child: Row(
                    children: [
                      const Expanded(child: Text("Couldn't load categories.")),
                      TextButton(
                        onPressed: context
                            .read<CategoriesCubit>()
                            .getCategories,
                        child: const Text('Try again'),
                      ),
                    ],
                  ),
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
                return const ProductsGridShimmer();
              }

              if (state is HomeFailure) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: AppStateView(
                    icon: Icons.wifi_off_rounded,
                    message: "Couldn't load products. Check your connection.",
                    onAction: context.read<HomeCubit>().retry,
                  ),
                );
              }

              if (state is HomeSuccess && state.products.isEmpty) {
                return const SliverFillRemaining(
                  hasScrollBody: false,
                  child: AppStateView(
                    icon: Icons.inventory_2_outlined,
                    message: 'No products in this category yet.',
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