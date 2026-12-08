import 'package:flutter/material.dart';
import 'package:men_store/core/theme/app_colors.dart';

abstract class AppTextStyle {
  AppTextStyle._();
  static const TextStyle title32 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    color: AppColors.primary
  );
  static const TextStyle subtitle16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary
  );
}