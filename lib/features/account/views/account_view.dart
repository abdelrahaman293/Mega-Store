import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';
import '../widgets/account_view_body.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text(
          'Account',
          style: AppTextStyle.title32,
        ),
      ),
      body: const AccountViewBody(),
    );
  }
}