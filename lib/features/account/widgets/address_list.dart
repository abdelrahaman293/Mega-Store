import 'package:flutter/material.dart';

import '../models/address_model.dart';
import 'address_card_item.dart';

class AddressList extends StatelessWidget {
  const AddressList({
    super.key,
    required this.addresses,
  });

  final List<AddressModel> addresses;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: addresses.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return AddressCardItem(
          address: addresses[index],
        );
      },
    );
  }
}