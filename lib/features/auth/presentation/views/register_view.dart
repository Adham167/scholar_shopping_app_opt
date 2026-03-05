import 'package:flutter/material.dart';
import 'package:scholar_shopping_app_opt/core/constants/app_colors.dart';
import 'package:scholar_shopping_app_opt/core/constants/app_styles.dart';
import 'package:scholar_shopping_app_opt/features/auth/presentation/widgets/register_view_body.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        leading: SizedBox(),
        title: Text(
          "Register",
          style: AppStyles.styleBold20.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.lightPrimary,
      ),

      body: RegisterViewBody(),
    );
  }
}
