import 'package:flutter/material.dart';

class CustomFormTextField extends StatelessWidget {
  const CustomFormTextField({
    super.key,
    required this.hint,
    required this.lable,
    required this.icon,
    this.icon2,
    this.visible = true,
    this.address = false,
  });

  final String hint;
  final String lable;
  final Icon icon;
  final Widget? icon2;
  final bool visible;
  final bool address;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: visible,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: address ? 32 : 16),
        hintText: hint,
        labelText: lable,
        prefixIcon: icon,
        suffixIcon: icon2,
      ),
    );
  }
}
