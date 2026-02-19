import 'package:flutter/material.dart';
import 'package:food_app/presentation/email_verification_page/email_vetification_page.dart';
import 'package:food_app/presentation/login_page/widgets/email_field.dart';
import 'package:food_app/presentation/login_page/widgets/login_bg.dart';
import 'package:food_app/presentation/login_page/widgets/login_title.dart';
import 'package:food_app/presentation/widgets/primary_button.dart';
import 'package:food_app/core/constants/app_texts.dart';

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
