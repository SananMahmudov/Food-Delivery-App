import 'package:flutter/material.dart';
import 'package:food_app/features/onboarding_page/presentation/on_boarding_page.dart';
import 'package:get_storage/get_storage.dart';
import 'package:food_app/features/auth/login_page/presentation/login_page.dart';

class SplashPageProvider extends ChangeNotifier {
  void navigateToNextPage(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));

    final box = GetStorage();
    bool isFirstTime = box.read('isFirstTime') ?? true;

    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => isFirstTime ? const OnBoardingPage() : const LoginPage(),
        ),
      );
    }
  }
}