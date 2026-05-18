import 'package:flutter/material.dart';
import 'package:food_app/core/theme/app_theme.dart';
import 'package:food_app/features/splash_page/logic/provider/splash_page_provider.dart';
import 'package:food_app/shared/services/app_router.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
      builder: (context, child) {
        return ChangeNotifierProvider(
          create: (context) => SplashPageProvider(),
          child: child,
        );
      },
    );
  }
}
