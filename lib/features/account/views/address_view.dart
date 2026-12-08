import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:men_store/core/theme/app_text_style.dart';
import 'package:men_store/features/account/cubits/address_cubit.dart';

import '../widgets/address_view_body.dart';

class AddressView extends StatelessWidget {
  const AddressView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
     create: (context) => AddressCubit()..getLocations(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          elevation: 0,
          centerTitle: true,
          title: Text('Address',style: AppTextStyle.title32,),
        ),
        body: AddressViewBody(),
      ),
    );
  }
}
