
import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class OnboardingSubTitle extends StatelessWidget {
  const OnboardingSubTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: TextAlign.center,
      AppTexts.subtitle,
      style: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 16,
        color: AppColors.primaryTextColor,
      ),
    );
  }
}
