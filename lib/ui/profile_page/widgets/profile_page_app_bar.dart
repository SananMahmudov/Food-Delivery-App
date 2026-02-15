import 'package:flutter/material.dart';
import 'package:food_app/ui/home_page/widgets/menu_icon.dart';
import 'package:food_app/utils/constants/app_texts.dart';

class ProfilePageAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ProfilePageAppBar({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MenuIcon(size: 16, icon: Icon(Icons.arrow_back_ios)),
          Text(text ?? AppTexts.allCategories),
          MenuIcon(icon: Icon(Icons.more_horiz)),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
