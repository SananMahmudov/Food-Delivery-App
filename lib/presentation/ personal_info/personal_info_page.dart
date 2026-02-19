import 'package:flutter/material.dart';
import 'package:food_app/presentation/login_page/widgets/email_field.dart';
import 'package:food_app/presentation/login_page/widgets/login_title_text.dart';
import 'package:food_app/presentation/widgets/primary_button.dart';
import 'package:food_app/presentation/profile_page/widgets/profile_page_app_bar.dart';
import 'package:food_app/presentation/widgets/custom_text_field.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/constants/app_texts.dart';

class PersonalInfoPage extends StatelessWidget {
  const PersonalInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ProfilePageAppBar(text: AppTexts.editProfile),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 25),
                Stack(
                  children: [
                    const CircleAvatar(radius: 50),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.primaryColor,
                        child: Icon(
                          Icons.edit_outlined,
                          size: 16,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),
            LoginTitleText(text: AppTexts.name),
            NameTextField(),
            SizedBox(height: 24),
            EmailField(),
            LoginTitleText(text: AppTexts.phoneNumber),
            NameTextField(hintText: AppTexts.hintNumber),
            SizedBox(height: 24),
            LoginTitleText(text: AppTexts.bio),
            NameTextField(hintText: AppTexts.profileStatus, maxLines: 5),
            SizedBox(height: 24),
            PrimaryButton(onPressed: () {}, text: AppTexts.save),
          ],
        ),
      ),
    );
  }
}
