import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';

class LoginTitle extends StatelessWidget {
  const LoginTitle({super.key, this.text, this.subText, this.left, this.right});
  final String? text;
  final String? subText;
  final double? left;
  final double? right;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 150,
      left: left,
      right: right,
      child: Column(
        children: [
          Text(
            text ?? '',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60),
            child: Text(
              subText ?? '',
              style: TextStyle(color: AppColors.greyText, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
