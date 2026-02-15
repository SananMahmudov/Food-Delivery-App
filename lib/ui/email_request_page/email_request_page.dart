import 'package:flutter/material.dart';
import 'package:food_app/ui/email_verification_page/email_vetification_page.dart';
import 'package:food_app/ui/login_page/widgets/email_field.dart';
import 'package:food_app/ui/login_page/widgets/login_bg.dart';
import 'package:food_app/ui/login_page/widgets/login_title.dart';
import 'package:food_app/ui/onboarding_page/widgets/primary_button.dart';
import 'package:food_app/utils/constants/app_texts.dart';

class EmailRequestPage extends StatelessWidget {
  const EmailRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              LoginBg(),
              LoginTitle(
                text: AppTexts.forgotPassword,
                subText: AppTexts.forgotSubText,
              ),
            ],
          ),
          SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                EmailField(),
                PrimaryButton(onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const EmailVetificationPage()));
                }, text: AppTexts.sendCode),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
