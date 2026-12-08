import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/category_model.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(CategoriesInitial());
  final Dio dio = Dio();

  Future<void> getCategories() async {
    emit(CategoriesLoading());
    try {
      final response = await dio.get(
        'https://dummyjson.com/products/category-list',
      );
      final List<dynamic> data = response.data;
      
      // نحول كل نص إلى CategoryModel ونعطيه id يبدأ من 1
      final categories = List.generate(
        data.length,
        (index) => CategoryModel.fromString(data[index].toString(), index + 1),
      );

      categories.insert(
        0,
        CategoryModel(
          id: 0,
          name: 'All',
          slug: 'all',
          image: '',
          creationAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );
      emit(CategoriesSuccess(categories));
    } catch (e) {
      emit(CategoriesFailure(e.toString()));
    }
  }
}