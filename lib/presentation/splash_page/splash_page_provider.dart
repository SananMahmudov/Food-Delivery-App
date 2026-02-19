import 'package:flutter/material.dart';
import 'package:food_app/presentation/onboarding_page/on_boarding_page.dart';

class SplashPageProvider extends ChangeNotifier{
  Future<void> navigateToOnboardingPage(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const OnBoardingPage()));
      notifyListeners();
    });
  }
}