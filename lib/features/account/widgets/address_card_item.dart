import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../models/address_model.dart';

class AddressCardItem extends StatelessWidget {
  const AddressCardItem({super.key, required this.address});

  final AddressModel address;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      tileColor: Colors.grey.shade100,
      leading: const Icon(
        Icons.location_on_outlined,
        color: AppColors.textSecondary,
      ),
      title: Text(address.name),
      subtitle: Text(address.description),
      trailing: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.edit_outlined),
      ),
    );
  }
}
