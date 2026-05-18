import 'package:flutter/material.dart';
import 'package:food_app/features/home_page/widgets/menu_icon.dart';
import 'package:food_app/features/home_page/widgets/shopping_button.dart';
import 'package:food_app/features/network_audio_screen/presentation/network_audio_screen.dart';
import 'package:food_app/features/network_video_screen/presentation/network_video_screen.dart';
import 'package:food_app/features/profile_page/presentation/profile_page.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';
import 'package:go_router/go_router.dart';

class HomePageAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomePageAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            MenuIcon(
              onPressed: () {
                context.go('/profile');
                // Navigator.pushReplacement(
                //   context,
                //   MaterialPageRoute(builder: (_) => const ProfilePage()),
                // );
              },
            ),
            const SizedBox(width: 18),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.deliverTo,
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppTexts.halalLabOffice,
                      style: TextStyle(color: AppColors.primaryTextColor),
                    ),
                    Icon(
                      Icons.arrow_drop_down,
                      size: 30,
                      color: AppColors.primaryTextColor,
                    ),
                  ],
                ),
              ],
            ),
            Spacer(),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NetworkAudioScreen(),
                  ),
                );
              },
              child: ShoppingButton(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
