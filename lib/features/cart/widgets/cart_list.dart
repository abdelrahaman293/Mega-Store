import 'package:flutter/material.dart';

import '../model/cart_model.dart';
import 'cart_item.dart';

class CartList extends StatelessWidget {
  const CartList({
    super.key,
    required this.products,
  });

  final List<CartProductModel> products;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: products.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final product = products[index];

        return CartItem(
          image: product.thumbnail,
          title: product.title,
          size: 'L',
          price: product.price.toInt(),
          quantity: product.quantity,
          onAdd: () {},
          onRemove: () {},
          onDelete: () {},
        );
      },
    );
  }
}