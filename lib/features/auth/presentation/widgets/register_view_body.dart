import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scholar_shopping_app_opt/app/router/app_router.dart';
import 'package:scholar_shopping_app_opt/core/constants/app_colors.dart';
import 'package:scholar_shopping_app_opt/core/widgets/custom_button.dart';
import 'package:scholar_shopping_app_opt/core/widgets/custom_text.dart';
import 'package:scholar_shopping_app_opt/core/widgets/custom_text_field.dart';
import 'package:scholar_shopping_app_opt/features/auth/presentation/widgets/gender_drop_down.dart';

class RegisterViewBody extends StatefulWidget {
  const RegisterViewBody({super.key});

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody> {
  bool visible1 = true;
  bool visible2 = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height / 30),
              PhotoPickerWidget(),
              SizedBox(height: 32),

              CustomFormTextField(
                hint: 'Full Name',
                lable: "Enter Full Name",
                icon: Icon(Icons.person),
              ),
              SizedBox(height: 16),

              CustomFormTextField(
                hint: 'Email',
                lable: "Enter Your Email",
                icon: Icon(Icons.email),
              ),
              SizedBox(height: 16),

              CustomFormTextField(
                hint: 'Phone Number',
                lable: "Enter Phone Number",
                icon: Icon(Icons.phone),
              ),
              SizedBox(height: 16),
              GenderDropDown(),
              SizedBox(height: 16),

              CustomFormTextField(
                hint: 'Address',
                lable: "Address",
                address: true,
                icon: Icon(Icons.location_on),
              ),
              SizedBox(height: 16),

              CustomFormTextField(
                hint: 'Password',
                lable: "Enter Password",
                icon: Icon(Icons.lock),
                visible: visible1,
                icon2: IconButton(
                  onPressed: () {
                    setState(() {
                      visible1 = !visible1;
                    });
                  },
                  icon: Icon(
                    visible1 ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
              SizedBox(height: 16),

              CustomFormTextField(
                hint: 'Confirm Password',
                lable: "Confirm  Password",
                icon: Icon(Icons.lock),
                visible: visible2,
                icon2: IconButton(
                  onPressed: () {
                    setState(() {
                      visible2 = !visible2;
                    });
                  },
                  icon: Icon(
                    visible2 ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
              SizedBox(height: 8),
              CustomText(
                tex1: "Already have an Account? ",
                tex2: "Sign In",
                ontap:
                    () => GoRouter.of(
                      context,
                    ).pushReplacement(AppRouter.kLoginView),
              ),
              SizedBox(height: 16),

              CustomElevatedButton(
                title: "Register",
                ontap: () {
                  GoRouter.of(context).pushReplacement(AppRouter.kLoginView);
                },
              ),

              SizedBox(height: MediaQuery.of(context).size.height / 10),
            ],
          ),
        ),
      ),
    );
  }
}

class PhotoPickerWidget extends StatelessWidget {
  const PhotoPickerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: const Color.fromARGB(255, 243, 240, 240),
          child: Icon(
            Icons.person,
            color: AppColors.lightTextSecondary,
            size: 45,
          ),
        ),

        Positioned(
          bottom: 0,
          right: 1,
          child: CircleAvatar(
            radius: 15,
            backgroundColor: AppColors.lightPrimary,
            child: Icon(Icons.camera_alt, size: 15),
          ),
        ),
      ],
    );
  }
}
