import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scholar_shopping_app_opt/app/router/app_router.dart';
import 'package:scholar_shopping_app_opt/core/constants/app_colors.dart';
import 'package:scholar_shopping_app_opt/core/constants/app_styles.dart';
import 'package:scholar_shopping_app_opt/core/widgets/custom_button.dart';
import 'package:scholar_shopping_app_opt/core/widgets/custom_text_field.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  bool visible = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height / 10),
              Icon(Icons.shopping_bag, size: 70, color: AppColors.lightPrimary),
              SizedBox(height: 32),
              Text(
                "Welcome Back !",
                style: AppStyles.styleBold33.copyWith(
                  color: AppColors.lightPrimary,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "Sign in to continue shopping",
                style: AppStyles.styleBold18,
              ),
              SizedBox(height: 32),

              CustomFormTextField(
                hint: 'Email',
                lable: "Email or Phone Number",
                icon: Icon(Icons.person),
              ),
              SizedBox(height: 24),

              CustomFormTextField(
                hint: 'Password',
                lable: "Enter Password",
                icon: Icon(Icons.lock),
                icon2: IconButton(
                  onPressed: () {
                    setState(() {
                      visible = !visible;
                    });
                  },
                  icon: Icon(visible ? Icons.visibility_off : Icons.visibility),
                ),
              ),
              SizedBox(height: 48),

              CustomElevatedButton(
                title: "Login",
                ontap: () {
                  GoRouter.of(context).pushReplacement(AppRouter.kHomeView);
                },
              ),
              SizedBox(height: 24),
              Text(
                "Forgot Password ?",
                style: AppStyles.styleSemiBold15.copyWith(
                  color: AppColors.lightPrimary,
                ),
              ),
              SizedBox(height: 48),
              Row(
                children: [
                  Expanded(child: Divider(height: 1, thickness: 1, indent: 2)),
                  SizedBox(width: 6),
                  Text("Or"),
                  SizedBox(width: 6),
                  Expanded(child: Divider(height: 1, thickness: 1, indent: 2)),
                ],
              ),

              SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pushReplacement(AppRouter.kRegisterView);
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.lightPrimary, width: 2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      "Create New Account",
                      style: AppStyles.styleSemiBold15.copyWith(
                        color: AppColors.lightPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height / 10),
            ],
          ),
        ),
      ),
    );
  }
}
