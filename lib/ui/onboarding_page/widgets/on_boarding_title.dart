

import 'package:flutter/material.dart';
import 'package:food_app/utils/constants/app_texts.dart';

class OnboardingTitle extends StatelessWidget {
  const OnboardingTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      AppTexts.title,
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
    );
  }
}