import 'package:flutter/material.dart';
import 'package:food_app/features/auth/login_page/presentation/login_page.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';
import 'package:get_storage/get_storage.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        GetStorage().write('isFirstTime', false);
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
