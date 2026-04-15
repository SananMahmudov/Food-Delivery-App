import 'package:flutter/material.dart';
import 'package:food_app/features/auth/login_page/widgets/email_field.dart';
import 'package:food_app/features/auth/login_page/widgets/login_bg.dart';
import 'package:food_app/features/auth/login_page/widgets/login_bg_svg.dart';
import 'package:food_app/features/auth/login_page/widgets/login_title.dart';
import 'package:food_app/features/auth/login_page/widgets/login_title_text.dart';
import 'package:food_app/features/auth/login_page/widgets/password_field.dart';
import 'package:food_app/shared/widgets/primary_button.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              LoginBg(),
              LoginBgSvg(),
              LoginTitle(
                text: AppTexts.signUp,
                subText: AppTexts.signupSub,
                left: 50,
              ),
            ],
          ),
          SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                LoginTitleText(text: AppTexts.name),
                SizedBox(height: 8),
                TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 22,
                      horizontal: 20,
                    ),
                    hintStyle: TextStyle(
                      color: AppColors.hintColor,
                      fontSize: 14,
                    ),
                    hintText: AppTexts.johnDoe,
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
                EmailField(),
                PasswordField(),
                SizedBox(height: 24),
                PasswordField(),
                SizedBox(height: 46),
                PrimaryButton(onPressed: () {}, text: AppTexts.signUp),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
