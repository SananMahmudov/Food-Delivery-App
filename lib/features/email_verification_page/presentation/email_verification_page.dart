import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:food_app/features/auth/login_page/widgets/login_bg.dart';
import 'package:food_app/features/auth/login_page/widgets/login_bg_svg.dart';
import 'package:food_app/features/auth/login_page/widgets/login_title.dart';
import 'package:food_app/shared/widgets/primary_button.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class EmailVetificationPage extends StatelessWidget {
  const EmailVetificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              LoginBg(),
              LoginTitle(
                left: 30,
                text: AppTexts.verification,
                subText: AppTexts.verificationSubTitle,
              ),
              LoginBgSvg(),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppTexts.code,
                      style: TextStyle(
                        color: AppColors.primaryGrey,
                        fontSize: 16,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        AppTexts.resentTime,
                        style: TextStyle(
                          color: AppColors.primaryGrey,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                OtpTextField(
                  numberOfFields: 4,
                  alignment: Alignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  showFieldAsBox: true,

                  decoration: InputDecoration(
                    fillColor: AppColors.black,
                    // enabledBorder: OutlineInputBorder(
                    //   borderSide: BorderSide(color: AppColors.black),
                    // ),
                  ),
                  borderRadius: BorderRadius.circular(12),
                  fieldHeight: 80,
                  borderWidth: 2,
                  fieldWidth: 80,
                  filled: true,
                  fillColor: AppColors.textFieldColor,
                  borderColor: AppColors.textFieldColor,
                ),
                SizedBox(height: 24),
                Column(
                  children: [
                    PrimaryButton(
                      onPressed: () {
                        // Navigator.pushReplacement(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (_) => const EmailVetificationPage(),
                        //   ),
                        // );
                      },
                      text: AppTexts.verify,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
