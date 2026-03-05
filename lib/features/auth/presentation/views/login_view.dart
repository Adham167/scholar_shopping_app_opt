import 'package:flutter/material.dart';
import 'package:scholar_shopping_app_opt/core/constants/app_colors.dart';
import 'package:scholar_shopping_app_opt/features/auth/presentation/widgets/login_view_body.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: LoginViewBody(),
    );
  }
}
