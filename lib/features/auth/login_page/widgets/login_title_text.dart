import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';


class LoginTitleText extends StatelessWidget {
  const LoginTitleText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text, 
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.primaryGrey,
          ),
        ),
      ],
    );
  }
}
