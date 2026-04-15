
import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.search, color: AppColors.hintColor),
        contentPadding: EdgeInsets.symmetric(
          vertical: 22,
          horizontal: 20,
        ),
        hintStyle: TextStyle(
          color: AppColors.hintColorSearch,
          fontSize: 14,
        ),
        hintText: AppTexts.searchHintText,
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
        fillColor: AppColors.fieldColor,
      ),
    );
  }
}
