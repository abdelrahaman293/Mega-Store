import 'package:flutter/material.dart';
import 'package:men_store/core/theme/app_colors.dart';
import 'package:men_store/core/theme/app_text_style.dart';
import 'package:men_store/features/home/models/category_model.dart';

class CategoriesList extends StatefulWidget {
  const CategoriesList({
    super.key,
    required this.categories,
    this.onCategorySelected,
  });

  final List<CategoryModel> categories;
  final ValueChanged<CategoryModel>? onCategorySelected;

  @override
  State<CategoriesList> createState() => _CategoriesListState();
}

class _CategoriesListState extends State<CategoriesList> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: widget.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final category = widget.categories[index];
          final isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });

              widget.onCategorySelected?.call(category);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryBlue
                    : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: const Color(0xFFE6E6E6),
                ),
              ),
              child: Center(
                child: Text(
                  category.name,
                  style: AppTextStyle.subtitle16.copyWith(
                    color: isSelected
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}