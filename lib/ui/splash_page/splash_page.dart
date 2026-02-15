import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_app/ui/splash_page/splash_page_provider.dart';
import 'package:food_app/utils/constants/app_assets.dart';
import 'package:food_app/ui/onboarding_page/on_boarding_page.dart';

class SplashPage extends StatelessWidget {
  SplashPage({super.key});

  final SplashPageProvider provider = SplashPageProvider();

  @override
  Widget build(BuildContext context) {
    provider.navigateToOnboardingPage(context);
    return Scaffold(
      body: SafeArea(
        child: Center(child: SvgPicture.asset(AppAssets.appLogo, width: 180)),
      ),
    );
  }
}
