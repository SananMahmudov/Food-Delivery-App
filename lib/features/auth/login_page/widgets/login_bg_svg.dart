import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_app/shared/constants/app_assets.dart';

class LoginBgSvg extends StatelessWidget {
  const LoginBgSvg({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      right: -15,
      child: SvgPicture.asset(
        AppAssets.backgroundSvg,
        width: 444,
        fit: BoxFit.cover,
      ),
    );
  }
}
