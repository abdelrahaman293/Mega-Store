import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:men_store/features/home/models/product_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com/',
    ),
  );

  Future<void> getProducts() async {
    emit(HomeLoading());

    try {
      final response = await dio.get('products');

      // البيانات في DummyJSON موجودة داخل مفتاح 'products'
      final List<dynamic> productsList = response.data['products'];
      final products = productsList
          .map((e) => ProductModel.fromJson(e))
          .toList();

      emit(HomeSuccess(products));
    } on DioException catch (e) {
      emit(
        HomeFailure(
          e.response?.data.toString() ??
              e.message ??
              'Something went wrong',
        ),
      );
    } catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }

  // مرر هنا category.slug (مثل 'mens-shirts' أو 'all')
  Future<void> getProductByCategory(String categorySlug) async {
    emit(HomeLoading());
    try {
      final Response response;
      if (categorySlug == 'all' || categorySlug.isEmpty) {
        response = await dio.get('products');
      } else {
        response = await dio.get('products/category/$categorySlug');
      }

      final List<dynamic> productsList = response.data['products'];
      final products = productsList
          .map((e) => ProductModel.fromJson(e))
          .toList();

      emit(HomeSuccess(products));
    } on DioException catch (e) {
      emit(
        HomeFailure(
          e.response?.data.toString() ??
              e.message ??
              'Something went wrong',
        ),
      );
    } catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }
}