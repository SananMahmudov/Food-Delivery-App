import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/home_page/cubit/cubit/home_cubit.dart';
import 'package:food_app/features/home_page/widgets/show_content.dart';
void showAd(BuildContext context) {
  // Находим кубит в контексте HomePage ПЕРЕД открытием диалога
  final cubit = context.read<HomeCubit>();

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return Dialog(
        backgroundColor: Colors.transparent,
        // Передаем захваченный кубит в виджет
        child: AdContent(adCubit: cubit), 
      );
    },
  );
}