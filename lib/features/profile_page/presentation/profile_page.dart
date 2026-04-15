import 'package:flutter/material.dart';
import 'package:food_app/features/%C2%A0personal_info/presentation/personal_info_page.dart';
import 'package:food_app/features/auth/login_page/presentation/login_page.dart';
import 'package:food_app/features/profile_page/widgets/profile_functions.dart';
import 'package:food_app/features/profile_page/widgets/profile_info.dart';
import 'package:food_app/features/profile_page/widgets/profile_page_app_bar.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ProfilePageAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListView(
            children: [
              SizedBox(height: 24),
              ProfileInfo(),
              SizedBox(height: 32),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.listTileColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PersonalInfoPage(),
                          ),
                        );
                      },
                      child: ProfileFunctions(
                        icon: Icon(Icons.person),
                        color: AppColors.primaryColor,
                        title: AppTexts.personalInfo,
                      ),
                    ),
                    ProfileFunctions(
                      icon: Icon(Icons.map_outlined),
                      color: AppColors.bluelight,
                      title: AppTexts.addresses,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.listTileColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    ProfileFunctions(
                      icon: Icon(Icons.shopping_bag_outlined),
                      color: AppColors.lightBlue,
                      title: AppTexts.cart,
                    ),
                    ProfileFunctions(
                      icon: Icon(Icons.favorite_outline),
                      color: AppColors.purple,
                      title: AppTexts.favorite,
                    ),
                    ProfileFunctions(
                      icon: Icon(Icons.notifications_outlined),
                      color: AppColors.lightYellow,
                      title: AppTexts.notifications,
                    ),
                    ProfileFunctions(
                      icon: Icon(Icons.payment_outlined),
                      color: AppColors.lightBlue,
                      title: AppTexts.paymentMethod,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.listTileColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    ProfileFunctions(
                      icon: Icon(Icons.shopping_bag_outlined),
                      color: AppColors.primaryColor,
                      title: AppTexts.faqs,
                    ),
                    ProfileFunctions(
                      icon: Icon(Icons.reviews_outlined),
                      color: AppColors.accentBlue,
                      title: AppTexts.userReview,
                    ),
                    ProfileFunctions(
                      icon: Icon(Icons.settings_outlined),
                      color: AppColors.bluelight,
                      title: AppTexts.settings,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.listTileColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: ProfileFunctions(
                          icon: Icon(Icons.logout_outlined),
                          color: AppColors.lightRed,
                          title: AppTexts.logOut,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
