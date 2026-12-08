import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:men_store/core/theme/app_text_style.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter({
    super.key,
    required this.text,
    required this.actionText,
    this.onTap,
    this.textStyle,
    this.actionStyle,
    this.textAlign = TextAlign.center,
  });

  final String text;
  final String actionText;
  final VoidCallback? onTap;
  final TextStyle? textStyle;
  final TextStyle? actionStyle;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: RichText(
        textAlign: textAlign,
        text: TextSpan(
          style: textStyle ?? AppTextStyle.subtitle16,
          children: [
            TextSpan(text: '$text '),
            TextSpan(
              text: actionText,
              style: actionStyle??AppTextStyle.title32.copyWith(fontSize: 16),
              recognizer: TapGestureRecognizer()..onTap = onTap,
            ),
          ],
        ),
      ),
    );
  }
}