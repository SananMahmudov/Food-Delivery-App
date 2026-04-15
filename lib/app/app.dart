import 'package:flutter/material.dart';
import 'package:food_app/core/theme/app_theme.dart';
import 'package:food_app/features/splash_page/presentation/splash_page.dart';
import 'package:food_app/features/splash_page/logic/provider/splash_page_provider.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: ChangeNotifierProvider(
        create: (context) => SplashPageProvider(),
        child: SplashPage(),
      ),
    );
  }
}
