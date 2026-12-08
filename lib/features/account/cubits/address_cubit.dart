import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:men_store/features/account/models/address_model.dart';

part 'address_state.dart';

class AddressCubit extends Cubit<AddressState> {
  AddressCubit() : super(AddressInitial());

  final Dio dio = Dio();

  Future<void> getLocations() async {
    emit(AddressLoading());

    try {
      final response = await dio.get(
        'https://api.escuelajs.co/api/v1/locations',
      );

      final addresses = (response.data as List)
          .map((e) => AddressModel.fromJson(e))
          .toList();

      emit(AddressSuccess(addresses));
    } on DioException catch (e) {
      emit(
        AddressFailure(
          errMessage:
              e.response?.data.toString() ??
              e.message ??
              'Something went wrong',
        ),
      );
    } catch (e) {
      emit(AddressFailure(errMessage: e.toString()));
    }
  }
}
