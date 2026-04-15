import 'package:flutter/material.dart';
import 'package:food_app/features/email_request_page/presentation/email_request_page.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class RememberMe extends StatefulWidget {
  const RememberMe({super.key});

  @override
  State<RememberMe> createState() => _RememberMeState();
}

class _RememberMeState extends State<RememberMe> {
  bool _isRememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Checkbox(
              side: BorderSide(color: AppColors.hintColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(4),
              ),
              checkColor: AppColors.hintColor,
              activeColor: AppColors.primaryGrey,
              value: _isRememberMe,
              onChanged: (bool? value) {
                setState(() {
                  _isRememberMe = value!;
                });
              },
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                AppTexts.rememberMe,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primaryTextColor,
                ),
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const EmailRequestPage()),
            );
          },
          child: Text(
            AppTexts.forgotPassword,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
