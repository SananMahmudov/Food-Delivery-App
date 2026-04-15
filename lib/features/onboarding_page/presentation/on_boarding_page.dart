import 'package:flutter/material.dart';
import 'package:food_app/features/auth/login_page/presentation/login_page.dart';
import 'package:food_app/features/onboarding_page/widgets/onboarding_data.dart';
import 'package:food_app/features/onboarding_page/widgets/page_indicator.dart';
import 'package:food_app/shared/widgets/primary_button.dart';
import 'package:food_app/features/onboarding_page/widgets/skip_button.dart';
import 'package:food_app/shared/constants/app_texts.dart';
import 'package:get_storage/get_storage.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 114),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onBoardingList.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final item = onBoardingList[index];
                  return Column(
                    children: [
                      item.image,
                      const SizedBox(height: 62),
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        item.subTitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            PageIndicator(
              currentIndex: currentIndex,
              count: onBoardingList.length,
            ),

            const SizedBox(height: 68),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: PrimaryButton(
                text: currentIndex == onBoardingList.length - 1
                    ? AppTexts.getStarted
                    : AppTexts.next,
                onPressed: () {
                  if (currentIndex < onBoardingList.length - 1) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    GetStorage().write('isFirstTime', false);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  }
                },
              ),
            ),
            const SizedBox(height: 16),
            SkipButton(),
          ],
        ),
      ),
    );
  }
}
