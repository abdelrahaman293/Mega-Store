import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:men_store/models/user_model.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  final Dio dio = Dio();

  Future<void> login({
    required String username,
    required String password,
  }) async {
    emit(LoginLoading());
    try {
      var response = await dio.post(
        'https://dummyjson.com/auth/login',
        options: Options(headers: {'Content-Type': 'application/json'}),
        data: {
          'username': username, // تم التعديل من 'email' إلى 'username'
          'password': password,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        UserModel userModel = UserModel.fromJson(response.data);
        emit(LoginSuccess());
      }
    } on DioException catch (e) {
      final message = e.response?.data['message'] ?? 'فشل تسجيل الدخول، تأكد من البيانات';
      emit(LoginFailure(errMessage: message));
    } catch (e) {
      emit(LoginFailure(errMessage: e.toString()));
    }
  }
}