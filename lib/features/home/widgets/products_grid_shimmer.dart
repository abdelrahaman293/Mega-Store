import 'package:flutter/material.dart';
import 'package:men_store/core/widgets/app_shimmer.dart';

import 'products_grid.dart';

class ProductsGridShimmer extends StatelessWidget {
  const ProductsGridShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (_, _) => const AppShimmer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ShimmerBox(width: double.infinity, radius: 16),
              ),
              SizedBox(height: 12),
              ShimmerBox(width: double.infinity, height: 18),
              SizedBox(height: 8),
              ShimmerBox(width: 80, height: 16),
            ],
          ),
        ),
        childCount: 6,
      ),
      gridDelegate: ProductsGrid.gridDelegate,
    );
  }
}
