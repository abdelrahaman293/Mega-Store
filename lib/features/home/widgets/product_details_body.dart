import 'package:flutter/material.dart';
import 'package:men_store/core/constants/hero_tags.dart';
import 'package:men_store/core/theme/app_colors.dart';
import 'package:men_store/core/theme/app_text_style.dart';
import 'package:men_store/core/widgets/app_button.dart';
import 'package:men_store/core/widgets/app_network_image.dart';
import 'package:men_store/core/widgets/hero_text.dart';
import 'package:men_store/features/home/models/product_model.dart';

class ProductDetailsBody extends StatelessWidget {
  const ProductDetailsBody({super.key, required this.productModel});

  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 300,
                  child: Hero(
                    tag: HeroTags.productImage(productModel.id),
                    transitionOnUserGestures: true,
                    child: AppNetworkImage(
                      url: productModel.images.firstOrNull ?? '',
                      semanticLabel: productModel.title,
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                Text(
                  productModel.title,
                  style: AppTextStyle.title32.copyWith(fontSize: 28),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      '4.0/5',
                      style: AppTextStyle.subtitle16.copyWith(
                        decoration: TextDecoration.underline,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(45 reviews)',
                      style: AppTextStyle.subtitle16.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Text(productModel.description, style: AppTextStyle.subtitle16),
              ],
            ),
          ),
        ),

        Container(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Price', style: AppTextStyle.subtitle16),
                    const SizedBox(height: 4),
                    HeroText(
                      tag: HeroTags.productPrice(productModel.id),
                      text: '\$ ${productModel.price}',
                      style: AppTextStyle.title32.copyWith(fontSize: 24),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: AppButton(text: 'Add to Cart', onPressed: () {}),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
