import 'package:flutter/material.dart';
import 'package:food_app/features/home_page/presentation/home_page.dart';
import 'package:food_app/features/home_page/widgets/menu_icon.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class ProfilePageAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ProfilePageAppBar({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MenuIcon(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
              );
            },
            size: 16,
            icon: Icon(Icons.arrow_back_ios),
          ),
          Text(text ?? AppTexts.allCategories),
          MenuIcon(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
