import 'package:flutter/material.dart';
import 'package:food_app/ui/splash_page/splash_page.dart';
import 'package:food_app/utils/constants/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          scrolledUnderElevation: 0,
          backgroundColor: AppColors.white,
        ),
      ),
      home: const SplashPage(),
    );
  }
}
