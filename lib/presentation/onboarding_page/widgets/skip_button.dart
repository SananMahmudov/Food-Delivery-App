import 'package:flutter/material.dart';
import 'package:food_app/presentation/login_page/login_page.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/constants/app_texts.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      },
      child: const Text(
        AppTexts.skip,
        style: TextStyle(color: AppColors.primaryTextColor),
      ),
    );
  }
}
