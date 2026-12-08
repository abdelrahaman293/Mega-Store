import 'package:flutter/material.dart';
import 'package:men_store/core/theme/app_colors.dart';
import 'package:men_store/core/theme/app_text_style.dart';
import 'package:men_store/core/widgets/app_text_form_field.dart';

class TitleTextFiled extends StatelessWidget {
  const TitleTextFiled({
    super.key,
    required this.title,
    required this.hintText,
    this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.focusNode,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.suffixIcon,
    this.prefixIcon,
    this.onSuffixTap,
    this.maxLines = 1,
    this.minLines,
  });

  final String title;
  final String hintText;

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final VoidCallback? onTap;
  final VoidCallback? onSuffixTap;

  final bool obscureText;
  final bool readOnly;
  final bool enabled;

  final int? maxLines;
  final int? minLines;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyle.subtitle16.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: 8),
        AppTextFormField(
          hintText: hintText,
          controller: controller,
          focusNode: focusNode,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          validator: validator,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
          onTap: onTap,
          obscureText: obscureText,
          readOnly: readOnly,
          enabled: enabled,
          maxLines: maxLines,
          minLines: minLines,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          onSuffixTap: onSuffixTap,
          fillColor: Colors.white,
        ),
      ],
    );
  }
}
