import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:men_store/core/theme/app_colors.dart';
import 'package:men_store/core/widgets/app_state_view.dart';
import 'package:men_store/features/home/views/home_view.dart';

import '../../main_nav_bar/bottom_nav_bar.dart';
import '../cubits/add_cart_cubit.dart';
import '../cubits/cart_cubit.dart';
import 'cart_list.dart';
import 'cart_view_shimmer.dart';
import 'checkout_button.dart';
import 'order_summry.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddCartCubit, AddCartState>(
      listener: (context, state) {
        if (state is AddCartLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is AddCartSuccess) {
          Navigator.pop(context);

          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) {
              return AlertDialog(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                contentPadding: const EdgeInsets.all(24),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        color: AppColors.primaryBlue,
                        size: 56,
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Order Placed!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryBlue,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Your order has been placed successfully.\nThank you for shopping with us!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => BottomNavBar()),
                          );
                        },
                        child: const Text(
                          'OK',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }

        if (state is AddCartFailure) {
          Navigator.pop(context); // close loading

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
      },
      child: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return const CartViewShimmer();
          }

          if (state is CartFailure) {
            return AppStateView(
              icon: Icons.wifi_off_rounded,
              message: "Couldn't load your cart.",
              onAction: context.read<CartCubit>().getCart,
            );
          }

          if (state is CartSuccess && state.cart.products.isEmpty) {
            return const AppStateView(
              icon: Icons.shopping_cart_outlined,
              message: 'Your cart is empty.',
            );
          }

          if (state is CartSuccess) {
            return Column(
              children: [
                const SizedBox(height: 24),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: CartList(products: state.cart.products),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x12000000),
                        blurRadius: 16,
                        offset: Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      OrderSummary(
                        subtotal: state.cart.total,
                        total: state.cart.discountedTotal,
                      ),

                      const SizedBox(height: 24),

                      CheckoutButton(
                        onPressed: () {
                          context.read<AddCartCubit>().checkout(
                            userId: 1,
                            products: state.cart.products
                                .map(
                                  (e) => {"id": e.id, "quantity": e.quantity},
                                )
                                .toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
