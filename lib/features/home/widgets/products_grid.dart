
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'product_card.dart';

class ProductsGrid extends StatelessWidget {
  const ProductsGrid({
    super.key,
    required this.products,
  });

  final List<ProductModel> products;

  /// Shared with the loading shimmer so both lay out identically.
  static const gridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: 20,
    mainAxisSpacing: 24,
    childAspectRatio: .63,
  );

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
            (context, index) => ProductCard(
          product: products[index],
        ),
        childCount: products.length,
      ),
      gridDelegate: gridDelegate,
    );
  }
}