import 'package:flutter/material.dart';
import 'package:food_app/features/auth/login_page/widgets/login_title_text.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class EmailField extends StatefulWidget {
  const EmailField({super.key});

  @override
  State<EmailField> createState() => _EmailFieldState();
}

class _EmailFieldState extends State<EmailField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LoginTitleText(text: AppTexts.email),
        SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 22, horizontal: 20),
            hintStyle: TextStyle(color: AppColors.hintColor, fontSize: 14),
            hintText: AppTexts.loginHintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),

            filled: true,
            fillColor: AppColors.textFieldColor,
          ),
        ),
        SizedBox(height: 24),

      ],
    );
  }
}
