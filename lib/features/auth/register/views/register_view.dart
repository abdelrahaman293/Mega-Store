import 'package:flutter/material.dart';

import '../../login/widgets/auth_footer.dart';
import '../widgets/register_view_body.dart';



class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: RegisterViewBody(),
    );
  }
}
