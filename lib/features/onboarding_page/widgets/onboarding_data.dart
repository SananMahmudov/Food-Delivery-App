import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_app/shared/constants/app_assets.dart';
import 'package:food_app/shared/constants/app_texts.dart';

class OnBoardingModel {
  final Widget image;
  final String title;
  final String subTitle;

  OnBoardingModel({
    required this.image,
    required this.title,
    required this.subTitle,
  });
}

final List<OnBoardingModel> onBoardingList = [
  OnBoardingModel(
    image: SvgPicture.asset(AppAssets.rectangle),
    title: AppTexts.title,
    subTitle: AppTexts.subtitle,
  ),
  OnBoardingModel(
    image: SvgPicture.asset(AppAssets.rectangle),
    title: AppTexts.title,
    subTitle: AppTexts.subtitle,
  ),
  OnBoardingModel(
    image: SvgPicture.asset(AppAssets.rectangle),
    title: AppTexts.title,
    subTitle: AppTexts.subtitle,
  ),
  OnBoardingModel(
    image: SvgPicture.asset(AppAssets.rectangle),
    title: AppTexts.title,
    subTitle: AppTexts.subtitle,
  ),
];
