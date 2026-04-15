import 'package:flutter/material.dart';
import 'package:food_app/shared/constants/app_colors.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({super.key, this.text});
  final String? text;
  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

bool _obscureText = false;

class _PasswordFieldState extends State<PasswordField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          obscureText: _obscureText,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 22, horizontal: 20),
            hintStyle: TextStyle(color: AppColors.hintColor, fontSize: 14),
            hintText: AppTexts.obscureText,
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
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
              icon: Icon(
                _obscureText ? Icons.visibility : Icons.visibility_off,
                color: AppColors.hintColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
