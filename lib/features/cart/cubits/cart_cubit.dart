import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/cart_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com/',
    ),
  );

  Future<void> getCart() async {
    emit(CartLoading());

    try {
      final response = await dio.get('carts/user/1');

      final cart = CartModel.fromJson(
        response.data['carts'][0],
      );

      emit(CartSuccess(cart));
    } on DioException catch (e) {
      emit(
        CartFailure(
          e.response?.data.toString() ??
              e.message ??
              'Something went wrong',
        ),
      );
    } catch (e) {
      emit(CartFailure(e.toString()));
    }
  }
}