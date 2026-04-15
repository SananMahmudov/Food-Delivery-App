import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_app/features/splash_page/logic/provider/splash_page_provider.dart';
import 'package:food_app/shared/constants/app_assets.dart';

class SplashPage extends StatelessWidget {
  SplashPage({super.key});

  final SplashPageProvider provider = SplashPageProvider();

  @override
  Widget build(BuildContext context) {
    provider.navigateToNextPage(context);
    return Scaffold(
      body: SafeArea(
        child: Center(child: SvgPicture.asset(AppAssets.appLogo, width: 180)),
      ),
    );
  }
}
