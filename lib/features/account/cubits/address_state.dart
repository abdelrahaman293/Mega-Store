part of 'address_cubit.dart';

sealed class AddressState {}

final class AddressInitial extends AddressState {}

final class AddressLoading extends AddressState {}

final class AddressSuccess extends AddressState {
  final List<AddressModel> addresses;

  AddressSuccess(this.addresses);
}

final class AddressFailure extends AddressState {
  final String errMessage;

  AddressFailure({
    required this.errMessage,
  });
}