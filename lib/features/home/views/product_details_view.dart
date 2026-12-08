import 'package:flutter/material.dart';
import 'package:men_store/core/theme/app_text_style.dart';
import 'package:men_store/features/home/models/product_model.dart';
import 'package:men_store/features/home/widgets/product_details_body.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({
    super.key,
    required this.productModel,
  });

  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          'Details',
          style: AppTextStyle.title32.copyWith(fontSize: 24),
        ),
      ),
      body: ProductDetailsBody(
        productModel: productModel,
      ),
    );
  }
}