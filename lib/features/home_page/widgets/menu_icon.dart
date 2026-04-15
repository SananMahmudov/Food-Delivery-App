import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';

class MenuIcon extends StatelessWidget {
  const MenuIcon({super.key, this.icon, this.size, this.onPressed});

  final Icon? icon;
  final double? size;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: AppColors.secondaryGrey,
        shape: BoxShape.circle,
      ),

      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon?.icon ?? Icons.menu),
        iconSize: size,
      ),
    );
  }
}
