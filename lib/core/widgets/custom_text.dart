import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:scholar_shopping_app_opt/core/constants/app_colors.dart';
import 'package:scholar_shopping_app_opt/core/constants/app_styles.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key, required this.tex1, required this.tex2, this.ontap});
  final String tex1;
  final String tex2;
  final VoidCallback? ontap;
  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(children: [TextSpan(text: tex1,style: AppStyles.styleRegular12), 
      TextSpan(text: tex2,
      recognizer: TapGestureRecognizer()..onTap=ontap,
      style: AppStyles.styleBold15.copyWith(color: AppColors.lightPrimary))]),
    );
  }
}