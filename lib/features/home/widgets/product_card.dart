import 'package:flutter/material.dart';
import 'package:men_store/core/constants/hero_tags.dart';
import 'package:men_store/core/theme/app_colors.dart';
import 'package:men_store/core/theme/app_text_style.dart';
import 'package:men_store/core/widgets/app_network_image.dart';
import 'package:men_store/core/widgets/hero_text.dart';
import '../models/product_model.dart';
import '../views/product_details_view.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsView(
              productModel: product,
            ),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Hero(
            tag: HeroTags.productImage(product.id),
            transitionOnUserGestures: true,
            child: AppNetworkImage(
              url: product.images.firstOrNull ?? '',
              semanticLabel: product.title,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          product.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.subtitle16.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: 4),
        HeroText(
          tag: HeroTags.productPrice(product.id),
          text: '\$ ${product.price}',
          style: AppTextStyle.subtitle16,
        ),
      ],
    ),);
  }
}