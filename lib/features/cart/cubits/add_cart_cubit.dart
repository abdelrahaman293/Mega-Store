import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_cart_state.dart';

class AddCartCubit extends Cubit<AddCartState> {
  AddCartCubit() : super(AddCartInitial());

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com/',
    ),
  );

  Future<void> checkout({
    required int userId,
    required List<Map<String, dynamic>> products,
  }) async {
    emit(AddCartLoading());

    try {
      await dio.post(
        'carts/add',
        data: {
          "userId": userId,
          "products": products,
        },
      );

      emit(AddCartSuccess());
    } on DioException catch (e) {
      emit(
        AddCartFailure(
          e.response?.data.toString() ??
              e.message ??
              'Something went wrong',
        ),
      );
    } catch (e) {
      emit(AddCartFailure(e.toString()));
    }
  }
}