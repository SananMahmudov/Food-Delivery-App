import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.currentIndex,
    required this.count,
  });
  final int currentIndex;
  final int count;

  @override
  Widget build(BuildContext context) {
    return AnimatedSmoothIndicator(
      activeIndex: currentIndex,
      count: count,
      effect: WormEffect(
        
        activeDotColor: AppColors.primaryColor,
        dotColor: AppColors.ligtPrimaryColor,
        dotHeight: 10,
        dotWidth: 10,
      ),
    );
  }
}
