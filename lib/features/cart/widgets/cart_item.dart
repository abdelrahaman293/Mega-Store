import 'package:flutter/material.dart';
import 'package:men_store/core/theme/app_colors.dart';

import '../../../../core/theme/app_text_style.dart';
import 'quantity_selector.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
    required this.image,
    required this.title,
    required this.size,
    required this.price,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
    required this.onDelete,
  });

  final String image;
  final String title;
  final String size;
  final int price;
  final int quantity;

  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xffEAEAEA),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: const Color(0xffF7F7F7),
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.image),
              )
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: SizedBox(
              height: 88,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.subtitle16.copyWith(color: AppColors.primary),
                        ),
                      ),

                      GestureDetector(
                        onTap: onDelete,
                        child: const Icon(
                          Icons.delete,
                          color: Colors.red,
                          size: 22,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'Size $size',
                    style: AppTextStyle.subtitle16.copyWith(
                      color: Colors.grey,
                    ),
                  ),

                  const Spacer(),

                  Row(
                    children: [
                      Text(
                        '\$ $price',
                        style: AppTextStyle.subtitle16.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),

                      const Spacer(),

                      QuantitySelector(
                        quantity: quantity,
                        onAdd: onAdd,
                        onRemove: onRemove,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}