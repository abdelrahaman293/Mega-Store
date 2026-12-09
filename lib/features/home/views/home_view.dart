import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:men_store/core/theme/app_colors.dart';
import 'package:men_store/features/chat_bot/cubit/chat_bot_cubit.dart';
import 'package:men_store/features/chat_bot/views/chat_bot_view.dart';

import '../cubits/categories_cubit.dart';
import '../cubits/home_cubit.dart';
import '../widgets/home_view_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeCubit()..getProducts()),
        BlocProvider(create: (_) => CategoriesCubit()..getCategories()),
      ],
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          tooltip: 'Chat with our assistant',
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: Colors.white,
          onPressed: () {
            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (_) => ChatBotCubit(),

                  child: const ChatBotView(),
                ),
              ),
            );
          },
          child: const Icon(Icons.chat_bubble_outline),
        ),

        backgroundColor: Colors.white,
        body: HomeViewBody(),
      ),
    );
  }
}
