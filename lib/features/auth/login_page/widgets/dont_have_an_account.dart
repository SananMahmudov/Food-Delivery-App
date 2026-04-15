import 'package:flutter/material.dart';
import 'package:food_app/features/auth/sign_up_page/presentation/sign_up_page.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class DontHaveAnAccount extends StatelessWidget {
  const DontHaveAnAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppTexts.dontHaveAccount,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.primaryTextColor,
          ),
        ),
        SizedBox(width: 10),
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const SignUpPage()),
            );
          },
          child: Text(
            AppTexts.signUp,
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
