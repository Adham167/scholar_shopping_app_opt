import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({super.key, required this.title, this.ontap});
  final String title;
  final VoidCallback? ontap;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: ontap, child: Text(title));
  }
}
// GestureDetector(
//       onTap: ontap,
//       child: Container(
//         width: double.infinity,
//         height: 60,
//         decoration: BoxDecoration(
//           color: AppColors.lightPrimary,
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//     );