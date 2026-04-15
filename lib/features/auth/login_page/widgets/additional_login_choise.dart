import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_app/shared/constants/app_assets.dart';

class AdditionalLoginChoise extends StatelessWidget {
  const AdditionalLoginChoise({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 64),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(AppAssets.facebookLogo),
          SvgPicture.asset(AppAssets.twitterLogo),
          SvgPicture.asset(AppAssets.appleLogo),
        ],
      ),
    );
  }
}