import 'package:flutter/material.dart';
import 'package:food_app/features/home_page/presentation/home_page.dart';
import 'package:food_app/features/auth/login_page/widgets/additional_login_choise.dart';
import 'package:food_app/features/auth/login_page/widgets/dont_have_an_account.dart';
import 'package:food_app/features/auth/login_page/widgets/login_bg.dart';
import 'package:food_app/features/auth/login_page/widgets/login_bg_svg.dart';
import 'package:food_app/features/auth/login_page/widgets/email_field.dart';
import 'package:food_app/features/auth/login_page/widgets/login_title.dart';
import 'package:food_app/features/auth/login_page/widgets/login_title_text.dart';
import 'package:food_app/features/auth/login_page/widgets/password_field.dart';
import 'package:food_app/features/auth/login_page/widgets/remember_me.dart';
import 'package:food_app/shared/widgets/primary_button.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              LoginBg(),
              LoginBgSvg(),
              LoginTitle(text: AppTexts.login, subText: AppTexts.loginSub),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  SizedBox(height: 24),
                  EmailField(),
                  SizedBox(height: 8),
                  LoginTitleText(text: AppTexts.password),
                  PasswordField(),
                  SizedBox(height: 26),
                  RememberMe(),
                  SizedBox(height: 30),
                  PrimaryButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const HomePage()),
                      );
                    },
                    text: AppTexts.login,
                  ),
                  SizedBox(height: 30),
                  DontHaveAnAccount(),
                  SizedBox(height: 26),
                  AdditionalLoginChoise(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
