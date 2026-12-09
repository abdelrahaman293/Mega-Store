import 'package:flutter/material.dart';
import 'package:men_store/core/constants/hero_tags.dart';
import 'package:men_store/core/theme/app_colors.dart';
import 'package:men_store/core/theme/app_text_style.dart';
import 'package:men_store/core/widgets/app_button.dart';
import 'package:men_store/core/widgets/title_text_filed.dart';

import '../../login/widgets/auth_footer.dart';

class RegisterViewBody extends StatefulWidget {
  const RegisterViewBody({super.key});

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(
          top: 60,
          right: 24,
          left: 24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Create an account',
              style: AppTextStyle.title32,
            ),
            const SizedBox(height: 8),
            Text(
              'Let’s create your account.',
              style: AppTextStyle.subtitle16,
            ),
            const SizedBox(height: 24),

            TitleTextFiled(
              title: 'Full Name',
              hintText: 'Enter your full name',
              controller: _nameController,
              keyboardType: TextInputType.name,
            ),

            const SizedBox(height: 16),

            TitleTextFiled(
              title: 'User Name',
              hintText: 'Enter your email address',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 16),

            TitleTextFiled(
              title: 'Password',
              hintText: 'Enter your password',
              controller: _passwordController,
              obscureText: _obscurePassword,
              suffixIcon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.textSecondary,
              ),
              onSuffixTap: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),
            const SizedBox(height: 16),

            TitleTextFiled(
              title: 'Confirm Password',
              hintText: 'Enter your password',
              controller: _confirmPasswordController,
              obscureText: _obscureConfirmPassword,
              suffixIcon: Icon(
                _obscureConfirmPassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.textSecondary,
              ),
              onSuffixTap: () {
                setState(() {
                  _obscureConfirmPassword = !_obscureConfirmPassword;
                });
              },
            ),
            const SizedBox(height: 55),

            Hero(
              tag: HeroTags.primaryAction,
              child: AppButton(
                text: 'Create Account',
                onPressed: () {
                },
              ),
            ),
            Align(
              alignment: .center,
              child: AuthFooter(
                text: 'Already have an account?', actionText: 'Log In',onTap: (){
                Navigator.pop(context);
              },),
            ),
          ],
        ),
      ),
    );
  }
}