import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:men_store/core/constants/hero_tags.dart';
import 'package:men_store/core/theme/app_colors.dart';
import 'package:men_store/core/theme/app_text_style.dart';
import 'package:men_store/core/widgets/app_button.dart';
import 'package:men_store/core/widgets/title_text_filed.dart';
import 'package:men_store/features/auth/login/cubit/login_cubit/login_cubit.dart';

import '../../../home/views/home_view.dart';
import '../../../main_nav_bar/bottom_nav_bar.dart';
import '../../register/views/register_view.dart';
import 'auth_footer.dart';
import 'login_view_shimmer.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit,LoginState>(
      listener: (context,state){
        if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errMessage),backgroundColor: Colors.red,),
          );
        } else if (state is LoginSuccess) {
        Navigator.push(context, MaterialPageRoute(builder: ((context) => BottomNavBar()),),);
        }
      },
      builder: (context, state) {
        return SingleChildScrollView
      (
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
                'Login to your account',
                style: AppTextStyle.title32,
              ),
              const SizedBox(height: 8),
              Text(
                'It’s great to see you again.',
                style: AppTextStyle.subtitle16,
              ),
              const SizedBox(height: 24),
        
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
        
              const SizedBox(height: 55),

              Hero(
                tag: HeroTags.primaryAction,
                child: AppButton(
                  text: 'Sign in',
                  isLoading: state is LoginLoading,
                  onPressed: () {
                    context.read<LoginCubit>().login(
                      username: _emailController.text,
                      password: _passwordController.text,
                    );
                  },
                ),
              ),

              Align(
               alignment: .center,
                child: AuthFooter(
                  text: 'Don’t have an account?',
                  actionText: 'Join',
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterView()),);
                  },
                ),
              ),
            ],
          ),
        ),
      );}
    );
  }
}