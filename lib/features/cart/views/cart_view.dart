import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:men_store/core/theme/app_text_style.dart';
import 'package:men_store/features/cart/cubits/add_cart_cubit.dart';

import '../cubits/cart_cubit.dart';
import '../widgets/cart_view_body.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => CartCubit()..getCart(),
          ),
          BlocProvider(
            create: (_) => AddCartCubit(),
          ),
        ],
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: const Text(
            'My Cart',
            style: AppTextStyle.title32,
          ),
        ),
        body: const CartViewBody(),
      ),
    );
  }
}