import 'package:flutter/material.dart';
import 'package:men_store/features/account/views/address_view.dart';
import 'package:men_store/features/auth/login/views/login_view.dart';

import '../models/account_item_model.dart';
import 'account_list_tile.dart';

class AccountViewBody extends StatelessWidget {
  const AccountViewBody({super.key});

  @override
  Widget build(BuildContext context) {
   final items = <AccountItemModel>[
  AccountItemModel(
    title: 'My Orders',
    leadingIcon: Icons.receipt_long_outlined,
    onTap: () {},
  ),
  AccountItemModel(
    title: 'My Details',
    leadingIcon: Icons.person_outline,
    onTap: () {},
  ),
  AccountItemModel(
    title: 'Address Book',
    leadingIcon: Icons.location_on_outlined,
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AddressView()),
      );
    },
  ),
  AccountItemModel(
    title: 'FAQs',
    leadingIcon: Icons.quiz_outlined,
    onTap: () {},
  ),
  AccountItemModel(
    title: 'Help Center',
    leadingIcon: Icons.support_agent_outlined,
    onTap: () {},
  ),
];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return AccountListTile(
                  title: items[index].title,
                  leadingIcon: items[index].leadingIcon,
                  onTap: items[index].onTap,
                );
              },
            ),
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.red, fontWeight: .bold),
            ),
            onTap: () {
              _showLogoutDialog(context);
            },
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

void _showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) {
      return AlertDialog(
        shape: RoundedRectangleBorder(

          borderRadius: .circular(20),
        ),
        contentPadding: const EdgeInsets.all(24),
        elevation: 0,
        backgroundColor: Colors.white,

        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.red,
                  width: 3,
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.priority_high,
                  color: Colors.red,
                  size: 42,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Logout?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Are you sure you want to logout?',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginView(),
                    ),
                        (route) => false,
                  );
                },
                child: const Text(
                  'Yes, Logout',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                    color: Color(0xffE0E0E0),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'No, Cancel',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}