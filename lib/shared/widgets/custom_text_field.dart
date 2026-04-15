import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class NameTextField extends StatelessWidget {
  const NameTextField({
    super.key,
    this.hintText,
    this.vertical,
    this.horizontal, this.maxLines,
  });
  final double? vertical;
  final double? horizontal;
  final String? hintText;
  final int? maxLines;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextField(
        maxLines:maxLines ,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            vertical: vertical ?? 22,
            horizontal: horizontal ?? 20,
          ),
          hintStyle: TextStyle(color: AppColors.hintColor, fontSize: 14),
          hintText: hintText ?? AppTexts.johnDoe,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),

          filled: true,
          fillColor: AppColors.textFieldColor,
        ),
      ),
    );
  }
}
