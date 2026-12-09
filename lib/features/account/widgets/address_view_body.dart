import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/app_state_view.dart';
import '../cubits/address_cubit.dart';
import 'address_list.dart';
import 'address_shimmer.dart';

class AddressViewBody extends StatelessWidget {
  const AddressViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: BlocBuilder<AddressCubit, AddressState>(
        builder: (context, state) {
          if (state is AddressLoading) {
            return const AddressShimmer();
          }

          if (state is AddressFailure) {
            return AppStateView(
              icon: Icons.wifi_off_rounded,
              message: "Couldn't load your addresses.",
              onAction: context.read<AddressCubit>().getLocations,
            );
          }

          if (state is AddressSuccess && state.addresses.isEmpty) {
            return const AppStateView(
              icon: Icons.location_off_outlined,
              message: 'No saved addresses yet.',
            );
          }

          if (state is AddressSuccess) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Saved Address',
                  style: AppTextStyle.subtitle16.copyWith(
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(height: 14),

                Expanded(child: AddressList(addresses: state.addresses)),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
