import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
        ),

        backgroundColor: Colors.white,
        body: HomeViewBody(),
      ),
    );
  }
}
