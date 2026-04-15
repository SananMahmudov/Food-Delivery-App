import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_app/shared/constants/app_assets.dart';

class OnBoardingImage extends StatelessWidget {
  const OnBoardingImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      alignment: AlignmentGeometry.center,
      AppAssets.rectangle,
      height: 292,
      width: 240,
    );
  }
}
