import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';

class ProfileFunctions extends StatelessWidget {
  const ProfileFunctions({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
  });

  final Icon icon;
  final Color color;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.white,
        child: Icon(icon.icon, color: color),
      ),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 12),
    );
  }
}
